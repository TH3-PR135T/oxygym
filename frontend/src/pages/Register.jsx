export default function Register() {
  return (
    <div className="flex flex-col items-center justify-center h-[80vh]">
      <h2 className="text-3xl font-bold mb-6">Register</h2>
      <form className="bg-white text-black p-6 rounded-lg shadow-lg w-80 space-y-4">
        <input type="text" placeholder="Full Name" className="w-full p-2 border rounded" />
        <input type="email" placeholder="Email" className="w-full p-2 border rounded" />
        <input type="password" placeholder="Password" className="w-full p-2 border rounded" />
        <button className="bg-green-600 hover:bg-green-800 text-white px-4 py-2 rounded w-full">Register</button>
      </form>
    </div>
  );
}
