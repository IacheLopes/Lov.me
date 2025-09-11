import { Router } from "express";
import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();
const router = Router();

const SECRET_KEY = "my super secret key";

router.post("/register", async (req, res) => {
  const { nome, email, senha } = req.body;

  try {
    const userExists = await prisma.user.findUnique({ where: { email } });
    if (userExists)
      return res
        .status(400)
        .json({ error: "Já existe um usuário com esse email" });

    const senhaHash = await bcrypt.hash(senha, 10);

    const user = await prisma.user.create({
      data: { nome, email, senhaHash },
    });

    res.json(user);
  } catch (err) {
    res.status(500).json({ error: "Erro ao tentar registar, tente novamente" });
  }
});


router.post("/login", async(req, res)=>{
    const {email, senha} = req.body;

    try{
        const user = await prisma.user.findUnique({where: {email}});
        if (!user) return res.status(400).json({error:"Email ou senha incorretos"})

        const valid = await bcrypt.compare(senha, user.senhaHash);
        if (!valid) return res.status(400).json({error: "Email ou senha incorretos"})

        const token = jwt.sign({id: user.id}, SECRET_KEY, {expiresIn: "1d"});

        res.json({token});

    }catch(err){
        res.status(500).json({error:"Erro ao fazer login"});
    }

})

export default router;