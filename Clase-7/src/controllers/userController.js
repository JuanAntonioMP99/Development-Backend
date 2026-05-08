let users = [
    {id:1, name: "Juan Perez"},
    {id:2, name: "Maria Garcia"},
    {id:3, name: "Pepe Lopez"},
    {id:4, name: "Ana Guevara"},
    {id:5, name: "Patricio Estrella"},
];

const parseId = (req, res) => {
    const id = Number(req.params.id);

    if(!Number.isInteger(id) || id<1) {
        res.status(400).json({message: "El id debe der un entero mayor o igual a 1"}); 
        return null; 
    }

    return res.json(id);
};

const findUserIndexById = (id) => users.findIndex(u => u.id === id); 

const validateName = (req, res, ) => {
    const {name} = req.body; 
    if(name === undefined || name === null) {
        res.status(400).json({message: "El campo name es obligatorio"}); 
        return null
    }
    if(name !== undefined) {
        if(typeof name !== "string") {
            res.status(400).json({message: "El campo name debe ser un string"});
            return null; 
        }
        const trimmed = name.trim(); 
        if (trimmed.length < 2) {
            res.status(400).json({message: "El campo name debe tener al menos 2 caracteres"}); 
            return null
        }
        return trimmed; 
    }
    return undefined
};

const getUsers = (req, res) => {
    res.json(users);
};

const getUserBYId = (req, res) => {
    const id = parseId(req,res); 
    if (id === null || id === undefined) return; 
    let user = users.find((u) => u.id === id); 

    if (!user) {
        return res.status(404).json({message: "El id no existe"}); 
    }

    return res.json(user); 
};

const createUser = (req, res) => {
    const name = validateName(req, res); 
    if (name === null || name === undefined) return; 

    const nextId = users.length ? Math.max(...users.map((u) => u.id)) + 1 : 1; 
    const newUser = {id:nextId, name}; 
    users.push(newUser); 

    return res.status(201).json(newUser); 
};

const updateUser = (req, res) => {
    const id = parseId(req,res); 
    if (id === null) return; 

    const index = findUserIndexById(id); 

    if(index === -1){
        return res.status(404).json({message: "El id no existe"}); 
    }

    const name = validateName(req, res); 
    if (name === null || name === undefined) return; 

    const updated = {id,name}; 
    users[index] = updated; 
    return res.json(updated); 
};

const deleteUser = (req, res) => {
    //usar slice 
}

export {getUsers, getUserBYId, createUser, updateUser, deleteUser}