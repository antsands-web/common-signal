import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]

class WebsiteSmokeTests(unittest.TestCase):
    def read(self, path):
        return (ROOT / path).read_text(encoding="utf-8")

    def test_account_registration_is_explicitly_paused(self):
        page = self.read("account.html")
        self.assertIn('id="signup" type="button" disabled', page)
        self.assertIn("New registrations temporarily paused", page)
        self.assertIn("privacy and data-controller arrangements", page)

    def test_account_page_has_sign_in_and_canonical_redirect(self):
        page = self.read("account.html")
        self.assertIn("signInWithPassword", page)
        self.assertIn("https://thecommonsignal.cloud/account.html", page)
        self.assertIn("profile.html", page)

    def test_profile_requires_session_and_supports_signout(self):
        page = self.read("profile.html")
        self.assertIn("client.auth.getSession()", page)
        self.assertIn("client.auth.signOut()", page)
        self.assertIn(".from('profiles')", page)

    def test_privacy_notice_discloses_current_gaps(self):
        page = self.read("privacy.html")
        self.assertIn("formal legal entity and long-term data-controller arrangements have not yet been established", page)
        self.assertIn("private privacy contact", page)
        self.assertIn("retention", page)

    def test_demo_posts_are_labelled_as_fictional(self):
        page = self.read("community.html")
        self.assertIn("FICTIONAL EXAMPLES", page)
        self.assertIn("not real member activity", page)
        self.assertIn("DEMO POST", page)


    def test_community_has_native_member_composer_and_feed(self):
        page = self.read("community.html")
        self.assertIn('id="composer"', page)
        self.assertIn("from('posts')", page)
        self.assertIn("from('comments')", page)
        self.assertIn("from('post_votes')", page)
        self.assertIn("from('content_reports')", page)
        self.assertNotIn("issues/new?template=share-an-idea.yml", page)
        self.assertIn("New registrations are temporarily paused", page)

if __name__ == "__main__":
    unittest.main()
