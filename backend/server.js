const express = require('express');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// In-memory data storage (array)
let formData = [];
let idCounter = 1;

// GET - Retrieve all form data
app.get('/api/forms', (req, res) => {
    res.status(200).json({
        success: true,
        message: 'Data retrieved successfully',
        count: formData.length,
        data: formData
    });
});

// GET - Retrieve single form data by ID
app.get('/api/forms/:id', (req, res) => {
    const id = parseInt(req.params.id);
    const item = formData.find(f => f.id === id);
    
    if (!item) {
        return res.status(404).json({
            success: false,
            message: 'Data not found'
        });
    }
    
    res.status(200).json({
        success: true,
        data: item
    });
});

// POST - Create new form data
app.post('/api/forms', (req, res) => {
    const { name, email, message } = req.body;
    
    // Validation
    if (!name || !email) {
        return res.status(400).json({
            success: false,
            message: 'Name and email are required'
        });
    }
    
    const newData = {
        id: idCounter++,
        name,
        email,
        message: message || '',
        createdAt: new Date().toISOString()
    };
    
    formData.push(newData);
    
    res.status(201).json({
        success: true,
        message: 'Data saved successfully',
        data: newData
    });
});

// PUT - Update form data by ID
app.put('/api/forms/:id', (req, res) => {
    const id = parseInt(req.params.id);
    const index = formData.findIndex(f => f.id === id);
    
    if (index === -1) {
        return res.status(404).json({
            success: false,
            message: 'Data not found'
        });
    }
    
    const { name, email, message } = req.body;
    
    formData[index] = {
        ...formData[index],
        name: name || formData[index].name,
        email: email || formData[index].email,
        message: message !== undefined ? message : formData[index].message,
        updatedAt: new Date().toISOString()
    };
    
    res.status(200).json({
        success: true,
        message: 'Data updated successfully',
        data: formData[index]
    });
});

// DELETE - Delete form data by ID
app.delete('/api/forms/:id', (req, res) => {
    const id = parseInt(req.params.id);
    const index = formData.findIndex(f => f.id === id);
    
    if (index === -1) {
        return res.status(404).json({
            success: false,
            message: 'Data not found'
        });
    }
    
    const deleted = formData.splice(index, 1);
    
    res.status(200).json({
        success: true,
        message: 'Data deleted successfully',
        data: deleted[0]
    });
});

// Start server
app.listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
    console.log('Available endpoints:');
    console.log('  GET    /api/forms     - Get all form data');
    console.log('  GET    /api/forms/:id - Get single form data');
    console.log('  POST   /api/forms     - Create new form data');
    console.log('  PUT    /api/forms/:id - Update form data');
    console.log('  DELETE /api/forms/:id - Delete form data');
});

module.exports = app;
