import unittest,re,pathlib
ROOT=pathlib.Path(__file__).resolve().parents[1]
class SiteTests(unittest.TestCase):
 def test_links(self):
  for page in ROOT.glob('*.html'):
   if page.name=='404.html': continue
   for link in re.findall(r'(?:href|src)="([^"]+)"',page.read_text()):
    if link.startswith(('https://','http://')): continue
    path,_,anchor=link.partition('#')
    target=ROOT/path if path else page
    self.assertTrue(target.is_file(),f'{page.name}: {link}')
    if anchor: self.assertIn('id="'+anchor+'"',target.read_text())
 def test_metadata(self):
  for page in ROOT.glob('*.html'):
   self.assertIn('<title>',page.read_text())
   self.assertIn('name="viewport"',page.read_text())
if __name__=='__main__': unittest.main()
