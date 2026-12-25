Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F511606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jjXBMPWW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElOimP+Y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2243140B03;
	Fri, 25 Dec 2026 22:42:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OP6PP8F_h9Du; Fri, 25 Dec 2026 22:42:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CFEC740A8B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798238551;
	b=SZKINSpkDHmWTKOKi0Lz6veWNbb0pZmnI8om+6fy+HR+Jy3QzZmoP5DFlxxWe5oIsMrl
	 ycBecxoNkoN9n2AcmK81tBgB4hCRyWNMBR8GM878Apqs9loHvFPsbAVB9GpcekTDI6OC9
	 +6pcB2m82ikQAS3KIW3z92TudHANZOId/EsBsdOEYzwRpWoMx8h9pAGRpTKb7vPPsZKIu
	 S8fdOASEn1dLSWbKv4aybfjkBsTc42rq88txBx6EwxOF03XbbRUtFsaTo9O9zcIUsJEfa
	 34+jvei9T0RKljabBGEpK/9cBYwIkOmi5JTMSUqwBPoCrkDSCI5HeNswzveVdNcDskw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798238551;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MUTVUo0dfwo/WdlGuL2elUJipxMZzjSQyjkcflNLU+Y=;
	b=gN/BNySEFcybFZXYUIifGw5SLKGYn9rHBOJe3Fz6UIqIIn79Z835ki3IN19g0XqjYI7Z
	 BoeU2aplmGJHkqs9VQ/kKAoXc/xHhrFX0Y0C0G+ulBIKWbdkRfIw6pkBKgx1hoKVCTLwx
	 5V/76fUwM1OBajptvmaJV4kW5m+BHGHCZAQv6YPTENnW/Q0CNFnpFewfKeKfw64KRqFEa
	 bw387nrH40CIkfy9rA1QesOBEEVg496N90OBy5vrebc2AEHuTezF4nSq79XFA4Jl7rXol
	 7ciA9r2HfLtXJfHNfQxXIRyYuQ+rEaD1m+2Uh7/mU4mnxcPW4OgKfly24qAAvbfvWRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElOimP+Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798238550;
	bh=MUTVUo0dfwo/WdlGuL2elUJipxMZzjSQyjkcflNLU+Y=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=jjXBMPWW0KcxGCYT9cRivVCfsvdq+PeveM3vAs3KyIn9Fu8PbQRHSonCImoQDXxHX
	 32jMYkWg3eLvJk6J5XWAShgrjS4prvmeW6YEtB4ggyK3hi2axd2qmLBfW6rT0E617U
	 bvm9ykbpmQYBsv+GPwvS8IOpTstzCeig/4xlMeFZsmPISI6RnSjGYBceV2zDkmonS0
	 7fKkdNWi7oZiYniQaXZwFfFt0CBZPCHkyYzr2iVhm3/4pjR2WqGnPHPm/c+0FxUEuY
	 dX+OhVayhWCPoZ9MBu8VncCLas+VVcQx5fqEkcHG/t9X1YF7QR0NZNRMpwKHKQ/sMP
	 DOp0l6ZOmTCMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFEC740A8B;
	Fri, 25 Dec 2026 22:42:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 428F043
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:42:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2929340AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xNnKNiKcP-7B for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:42:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 69D494069D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::231; helo=mail-oi1-x231.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ElOimP+Y
Received: from mail-oi1-x231.google.com (mail-oi1-x231.google.com
 [IPv6:2607:f8b0:4864:20::231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 69D494069D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:42:24 +0000 (UTC)
Received: by mail-oi1-x231.google.com with SMTP id
 5614622812f47-58640fc199eso1465448b6e.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798238544; x=1798843344; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JfGClWBZ9fEp33dht3PUtfIdusCWLfa+/0QfyOUPZZc=;
 b=ElOimP+YoO4k8+xHgBm9N6jkB4leX4oCX8f6aWhb8//g5R8kgNRnYfNFFRS4b67KW6
 9pFhV2Yzq2j5WckyrmRgMQbmPWLUqYFIE+/NU56x1cfuz9G+NsUZmiMnc+sprFbu/rWZ
 ONyV0wXL2U0gbLWST0uHwNJVf6cg5MK5E7wxfl6XI9k+X5h6IrH+h6zPswCeFNpHFQxo
 RcZgsnjGmMVXflwFHztS0GWxBRbfl+xQuu3eRanKCfoWyqhkYdnWGeqakCXBeSs1GWLJ
 9HIU3jLXMO8l2EPSmy1aWcQH+EOE6jePTcj8uc2BS7oIkiaAYd4NGsBwdkxGtLlDoovG
 E5tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798238544; x=1798843344;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JfGClWBZ9fEp33dht3PUtfIdusCWLfa+/0QfyOUPZZc=;
 b=2Fz37lMktyDbBa3K4i4Wep+s7Gxg+y0j5en6CJRcD/CwMrcwMFHtkfKekgOe4YlG35
 7y/Tuz65V9NFIpCYMvMiu/yclmR2wx6pJlNC7vNqhJCmmxdj4DFI+nx8cH/Xt5E8rY26
 gLg9qxIfuDu57G9fx2bP/Dy1A2BUYv6byBCVNibaxxSapiKKY4LUnAeEYHiR0D0GZ9qw
 V8EbwkItcx8iHT88DptLsRHZ8NErVB5WAD7cD01TEMRTTEkTS+/dY3EYhxZM+VxFLiN7
 3x6Sja68QLi6Tvh3z/XLCb/IPG2tbJximmAwszqKgoXzMVFS8ChK2QCH3Ofp5zuKTedM
 IztA==
X-Gm-Message-State: AB4q+uEOwJOmr+fHKwm8rD+if16MXbBmXWLS2prJ0JeKl2aAnlQcknCR
 Fus2ZoveOg2k4qXHrj/0pncn0PViRp9dWWRcAFJtw98pT88c1/+WGWm3RlYGTw==
X-Gm-Gg: AZFdTZejHMbnA/aoXXiuS0DyKz8NtoywiIvZ2IMrU06HrcVCYe05KVg+p3HUBM2jA1d
 70QqheEaw9pbQyyYggnXc0N2nUppCNCYv6n2WR4GAYecjbxhp8GAMxL5cthwCcrS1tWWlM02WKf
 YtI1df403Ra6bOvdXYXsZTi2F5OOwugau1j1/dxFsSvJgTxxa5EmHDHqUfYzujfafXrdx+eRMtU
 AWubn7UvjxSuDtW/kKZyyLwFpURVdB1uvzd1hXL5ez9Wql0cMo+tzU7+bgJ0NWo4Prh/VAdic2R
 3oCjIkx+0Qb2/nWrftbdb8/r62Q1lMlBpKXXhrNPutN8CckuXlNsYI4kjfwVU72lP+Iz4pRbxsc
 BaCSVC3gPJUaaGdCQwW/tCjlOrBESvO26ESvhBw5foMFn2uEf9HEf67OJ3+JZt/R0HPajgQJ7MH
 q8x0NIcoB4mzlLkZmXC7wZ8e1Pv0MSt3lCEbkbOcOk7StWxzVz417ik63Jub3eGdYzxuCi7iwbB
 knuOiW8R4QKI48RIZ6iFRNK4ZZGZFDpEcwY23cwDRggnF3dPvqZ0+8Wo/LBB8iSshM3dOrNFAcP
 mzyqMAH7aiPGbeLidMb60lQG8MZ90GOQo/w2Xm2pEkCPcaQ3L1noEtioW2lxfMvs89owP3dbsIJ
 /yw0ntYHtoM25/DFPD7JEbOndebCD0e+O7+EjsRBicSGOAlLTdsDUjsaAqWRcRUgGpsgBBRvyh9
 3uJLVUNpA+W6mKlpg5NpWQivi6ImDOECWUER+DK4zIxorEVFY66cBhB4nhW3MrchOsJgJ/HB99W
 EKcTYpTDVw8rsA/BGKkmvPq1eVVkAuaVqZtsCXj77DPo1U=
X-Received: by 2002:a05:6808:1816:b0:580:3a97:637a with SMTP id
 5614622812f47-5899edd3683mr10694455b6e.67.1798238543536; 
 Fri, 25 Dec 2026 14:42:23 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58942ed8d15sm9580338b6e.10.2026.12.25.14.42.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 14:42:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 15:42:18 -0700
Message-ID: <20261225224218.1475214-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/1] utils/scanpypi: refactor to improve
 package updates and error handling
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch refactors the scanpypi utility to better handle package
updates and metadata loading failures. The main improvements are:

Add structured classes for file management:
- Introduce Makefile class to parse, update, and write .mk files
  using property-based getters/setters for VERSION, SOURCE, SITE,
  SETUP_TYPE, LICENSE, and LICENSE_FILES variables
- Introduce Hash class to manage .hash files with support for
  preserving license file order when no files are added/removed
- Introduce ConfigIn class to manage Config.in files with dependency
  tracking that preserves non-PyPI dependencies while updating PyPI
  package dependencies

Improve error handling and graceful degradation:
- Catch BackendUnavailable and ValueError exceptions during metadata
  loading and continue processing with limited information instead of
  failing
- Print full stack traces for metadata load failures to aid debugging
- Skip dependency detection when metadata loading fails but still
  create package files (.mk, .hash, Config.in)

Enhance license file handling:
- Detect when license files are unchanged by comparing file existence
  and hashes, preserving existing license information when unchanged
- Skip license file re-processing when files and hashes match
- Preserve license file order in .hash files when the set of license
  files remains the same

Update Config.in handling:
- Use Python's packaging module to evaluate requirement markers for
  Buildroot's Python version on Linux. Leave architecture and kernel
  conditions for manual review instead of using the build machine.
- Create Config.in files if they don't exist
- Update dependencies in existing Config.in files when metadata is
  available, including when there are no remaining requirements
- Preserve conditional selects and non-PyPI package dependencies

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Read and replace entire multiline assignments and add a round-trip
    test for LICENSE_FILES (Giulio Benetti).
  - Write the hashes of the selected source archive instead of picking
    an archive by filename order.
  - Identify license hashes by filename, retain manually selected files
    and drop obsolete entries.
  - Preserve conditional selects and distinguish missing metadata from
    an empty dependency list.
  - Evaluate dependency markers against Buildroot's Python version and
    document the new host dependency on Python's packaging module.
  - Add tests for archive, license, dependency and Config.in updates.
---
 docs/manual/adding-packages-python.adoc      |   4 +-
 support/testing/tests/utils/test_scanpypi.py | 170 ++++
 utils/scanpypi                               | 900 +++++++++++++------
 3 files changed, 783 insertions(+), 291 deletions(-)
 create mode 100644 support/testing/tests/utils/test_scanpypi.py

diff --git a/docs/manual/adding-packages-python.adoc b/docs/manual/adding-packages-python.adoc
index d6bae299a0..6c4d85c9ca 100644
--- a/docs/manual/adding-packages-python.adoc
+++ b/docs/manual/adding-packages-python.adoc
@@ -164,8 +164,8 @@ located in +utils/+ to automate the process.
 You can find the list of existing PyPI packages
 https://pypi.python.org[here].
 
-+scanpypi+ requires Python's +setuptools+ package to be installed on
-your host.
++scanpypi+ requires Python's +setuptools+ and +packaging+ packages to be
+installed on your host.
 
 When at the root of your buildroot directory just do :
 
diff --git a/support/testing/tests/utils/test_scanpypi.py b/support/testing/tests/utils/test_scanpypi.py
new file mode 100644
index 0000000000..65adc0ddc1
--- /dev/null
+++ b/support/testing/tests/utils/test_scanpypi.py
@@ -0,0 +1,170 @@
+"""Unit tests for utils/scanpypi."""
+
+import hashlib
+import runpy
+import tempfile
+import unittest
+from unittest.mock import patch
+
+import infra
+
+
+class TestScanPyPI(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        cls.scanpypi = runpy.run_path(infra.basepath("utils/scanpypi"))
+
+    def setUp(self):
+        tmpdir = tempfile.TemporaryDirectory()
+        self.addCleanup(tmpdir.cleanup)
+        self.pkg = self.scanpypi["BuildrootPackage"]("test", tmpdir.name)
+        self.pkg.pkg_dir.mkdir()
+
+    def test_update_multiline_license_files(self):
+        mk = self.pkg.makefile
+        following = "PYTHON_TEST_CPE_ID_VENDOR = test\n"
+        mk.mk_path.write_text("PYTHON_TEST_LICENSE_FILES = LICENSE \\\n\tCOPYING\n" + following)
+        mk.load()
+        self.assertEqual(mk.license_files, "LICENSE COPYING")
+        mk.license_files = "LICENSE"
+        mk.save()
+        self.assertEqual(mk.mk_path.read_text(), "PYTHON_TEST_LICENSE_FILES = LICENSE\n" + following)
+
+    def _prepare_update(self, header="# Locally computed sha256 checksums"):
+        pkg = self.pkg
+        pkg.tmp_extract = pkg.pkg_dir.parent / "src"
+        pkg.tmp_extract.mkdir()
+        pkg.version = "1.10"
+        pkg.filename = "test-1.10.tar.gz"
+        pkg.url = "https://example.org/" + pkg.filename
+        pkg.metadata_url = "https://example.org/test/json"
+        pkg.used_url = {"digests": {"md5": "a" * 32, "sha256": "b" * 64}}
+        pkg.metadata = {"info": {"classifiers": ["License :: OSI Approved :: MIT License"]}}
+        pkg.setup_metadata = {"method": "setuptools"}
+        pkg.makefile.mk_path.write_text(
+            "PYTHON_TEST_VERSION = 1.9\n"
+            "PYTHON_TEST_LICENSE_FILES = \\\n\tLICENSE \\\n\tNOTICE\n"
+        )
+        hashes = header + "\n"
+        for name in ("NOTICE", "LICENSE"):
+            (pkg.tmp_extract / name).write_text(name)
+            hashes += "sha256  {}  {}\n".format(hashlib.sha256(name.encode()).hexdigest(), name)
+        pkg.hashfile.hash_path.write_text("sha256  {}  test-1.9.tar.gz\n".format("c" * 64) + hashes)
+
+    def test_update_archive(self):
+        self._prepare_update()
+        self.pkg.create_package_mk()
+        self.pkg.create_hash_file()
+        hashes = self.pkg.hashfile.hash_path.read_text()
+        self.assertNotIn("test-1.9.tar.gz", hashes)
+        self.assertIn("md5  {}  test-1.10.tar.gz\n".format("a" * 32), hashes)
+        self.assertIn("sha256  {}  test-1.10.tar.gz\n".format("b" * 64), hashes)
+
+    def test_unchanged_licenses(self):
+        self._prepare_update("# License files, locally calculated")
+        self.pkg.create_package_mk()
+        self.pkg.create_hash_file()
+        mk = self.pkg.makefile.mk_path.read_text()
+        self.assertIn("PYTHON_TEST_LICENSE_FILES = \\\n\tLICENSE \\\n\tNOTICE\n", mk)
+        hashes = self.pkg.hashfile.hash_path.read_text()
+        self.assertLess(hashes.index("  NOTICE\n"), hashes.index("  LICENSE\n"))
+
+    def test_removed_license(self):
+        self._prepare_update()
+        (self.pkg.tmp_extract / "LICENSE").unlink()
+        self.pkg.create_package_mk()
+        self.pkg.create_hash_file()
+        self.assertIn("PYTHON_TEST_LICENSE_FILES = NOTICE\n", self.pkg.makefile.mk_path.read_text())
+        hashes = self.pkg.hashfile.hash_path.read_text()
+        self.assertIn("  NOTICE\n", hashes)
+        self.assertNotIn("  LICENSE\n", hashes)
+
+    def test_removed_all_licenses(self):
+        self._prepare_update()
+        for name in ("LICENSE", "NOTICE"):
+            (self.pkg.tmp_extract / name).unlink()
+        self.pkg.create_package_mk()
+        self.pkg.create_hash_file()
+        self.assertNotIn("PYTHON_TEST_LICENSE_FILES", self.pkg.makefile.mk_path.read_text())
+        hashes = self.pkg.hashfile.hash_path.read_text()
+        self.assertNotIn("  NOTICE\n", hashes)
+        self.assertNotIn("  LICENSE\n", hashes)
+
+    def test_changed_license(self):
+        self._prepare_update()
+        (self.pkg.tmp_extract / "LICENSE").write_bytes(b"updated")
+        self.pkg.create_package_mk()
+        self.pkg.create_hash_file()
+        hashes = self.pkg.hashfile.hash_path.read_text()
+        digest = hashlib.sha256(b"updated").hexdigest()
+        self.assertIn(f"sha256  {digest}  LICENSE\n", hashes)
+        self.assertLess(hashes.index("  NOTICE\n"), hashes.index("  LICENSE\n"))
+
+    def test_requirement_markers(self):
+        self.pkg.metadata = {"info": {"summary": "Test package"}}
+        self.pkg.setup_metadata = {"install_requires": [
+            'tomli; python_version < "3.11"',
+            'importlib-metadata; python_full_version < "3.10.1"',
+            'current>=1; python_version >= "3.11" or extra == "test"',
+            'existing; python_full_version >= "3.11.0" and sys_platform == "linux"',
+            'future; python_version >= "4.0"',
+            'pytest; extra == "test"',
+        ]}
+        packages = self.pkg.pkg_dir.parent
+        (packages / "python-existing").mkdir()
+        host = {"python_version": "3.9", "python_full_version": "3.9.0", "sys_platform": "win32"}
+        with patch("packaging.markers.default_environment", return_value=host):
+            missing = self.pkg.get_requirements(packages)
+        self.assertEqual(missing, {"current"})
+        self.pkg.create_or_update_config_in()
+        self.assertEqual(self.pkg.config_in.dependencies, ["python-current", "python-existing"])
+
+    def test_target_specific_markers(self):
+        path = self.pkg.config_in.config_path
+        path.write_text(
+            'config BR2_PACKAGE_PYTHON_TEST\n\tbool "python-test"\n'
+            '\tselect BR2_PACKAGE_PYTHON_ARM # runtime\n'
+            '\thelp\n\t  Test package.\n'
+        )
+        self.pkg.setup_metadata = {"install_requires": [
+            'arm; platform_machine == "aarch64"',
+            'x86; platform_machine == "x86_64"',
+            'common',
+        ]}
+        with patch("packaging.markers.default_environment", return_value={"platform_machine": "x86_64"}):
+            missing = self.pkg.get_requirements(self.pkg.pkg_dir.parent)
+        self.assertEqual(missing, {"common"})
+        self.pkg.create_or_update_config_in()
+        self.assertEqual(self.pkg.config_in.dependencies, ["python-arm", "python-common"])
+
+    def test_invalid_requirement(self):
+        self.pkg.setup_metadata = {"install_requires": ["valid", "invalid >= ?"]}
+        self.assertEqual(self.pkg.get_requirements(self.pkg.pkg_dir.parent), set())
+        self.assertIsNone(self.pkg.pkg_req)
+
+    def test_update_dependencies(self):
+        path = self.pkg.config_in.config_path
+        conditional = "\tselect BR2_PACKAGE_PYTHON_OPTIONAL if BR2_PACKAGE_FOO\n"
+        old = "\tselect BR2_PACKAGE_PYTHON_OLD # runtime\n"
+        original = (
+            "config BR2_PACKAGE_PYTHON_TEST\n"
+            '\tbool "python-test"\n'
+            f"{old}{conditional}"
+            "\tselect BR2_PACKAGE_ZLIB\n"
+            "\thelp\n\t  Test package.\n"
+        )
+        path.write_text(original)
+        self.pkg.create_or_update_config_in()
+        self.assertEqual(path.read_text(), original)
+
+        self.pkg.pkg_req = ["python-optional", "python-new"]
+        self.pkg.create_or_update_config_in()
+        updated = path.read_text()
+        self.assertIn(conditional, updated)
+        self.assertEqual(updated.count("BR2_PACKAGE_PYTHON_OPTIONAL"), 1)
+        self.assertIn("\tselect BR2_PACKAGE_PYTHON_NEW # runtime\n", updated)
+        self.assertNotIn("PYTHON_OLD", updated)
+
+        self.pkg.pkg_req = []
+        self.pkg.create_or_update_config_in()
+        self.assertEqual(path.read_text(), original.replace(old, ""))
diff --git a/utils/scanpypi b/utils/scanpypi
index 61879e39d4..884652b836 100755
--- a/utils/scanpypi
+++ b/utils/scanpypi
@@ -8,13 +8,13 @@ Any package built by scanpypi should be manually checked for
 errors.
 """
 import argparse
+import functools
 import json
 import sys
 import os
 import shutil
 import tarfile
 import zipfile
-import errno
 import hashlib
 import re
 import textwrap
@@ -26,6 +26,9 @@ import urllib.request
 import urllib.error
 import urllib.parse
 import io
+from pathlib import Path
+
+from packaging.requirements import InvalidRequirement, Requirement
 
 BUF_SIZE = 65536
 
@@ -99,10 +102,12 @@ def find_file_upper_case(filenames, path='./'):
     filenames -- List of filenames to be found
     path -- Path to the directory to search
     """
-    for root, dirs, files in os.walk(path):
+    search_path = Path(path)
+    for root, dirs, files in os.walk(search_path):
+        root_path = Path(root)
         for file in files:
             if file.upper() in filenames:
-                yield (os.path.join(root, file))
+                yield str(root_path / file)
 
 
 def pkg_buildroot_name(pkg_name):
@@ -122,6 +127,29 @@ def pkg_buildroot_name(pkg_name):
     return name
 
 
+@functools.lru_cache(maxsize=1)
+def marker_environment():
+    pkg_dir = Path(__file__).resolve().parents[1] / 'package/python3'
+    python = Makefile(pkg_dir, 'python3', 'PYTHON3')
+    python.load()
+    version = python._get_variable('VERSION_MAJOR')
+    full_version = python.version
+    if not version or not full_version:
+        sys.exit(f'Cannot read Python version from {python.mk_path}')
+    full_version = full_version.replace('$(PYTHON3_VERSION_MAJOR)', version)
+    return {
+        'python_version': version,
+        'python_full_version': full_version,
+        'implementation_name': 'cpython',
+        'implementation_version': full_version,
+        'platform_python_implementation': 'CPython',
+        'os_name': 'posix',
+        'sys_platform': 'linux',
+        'platform_system': 'Linux',
+        'extra': '',
+    }
+
+
 class DownloadFailed(Exception):
     pass
 
@@ -168,6 +196,434 @@ class BackendPathFinder:
         return spec
 
 
+class Makefile:
+    """Manages parsing, updating, and writing of Buildroot .mk files"""
+
+    # Standard variable ordering for Buildroot makefiles
+    VARIABLE_ORDER = [
+        'VERSION',
+        'SOURCE',
+        'SITE',
+        'SETUP_TYPE',
+        'LICENSE',
+        'LICENSE_FILES',
+        'CPE_ID_VENDOR',
+        'CPE_ID_PRODUCT',
+        'DEPENDENCIES',
+    ]
+
+    def __init__(self, pkg_dir, pkg_name, mk_name):
+        self.pkg_dir = Path(pkg_dir)
+        self.pkg_name = pkg_name
+        self.mk_name = mk_name
+        self.mk_path = self.pkg_dir / '{name}.mk'.format(name=pkg_name)
+        self.lines = []
+        self.is_host = False
+        self.is_target = False
+
+    def exists(self):
+        return self.mk_path.is_file()
+
+    def load(self):
+        """
+        Load existing .mk file into memory
+        """
+        if not self.mk_path.is_file():
+            self._create_new()
+            return
+
+        # Keep each logical line together, preserving its formatting on save.
+        self.lines = []
+        continued = False
+        with self.mk_path.open('r') as f:
+            for line in f:
+                if continued:
+                    self.lines[-1] += line
+                else:
+                    self.lines.append(line)
+
+                # Only an odd number of trailing backslashes escapes the newline.
+                text = line.rstrip('\n')
+                continued = (len(text) - len(text.rstrip('\\'))) % 2 == 1
+
+        for line in self.lines:
+            if '$(eval $(host-python-package))' in line:
+                self.is_host = True
+            if '$(eval $(python-package))' in line:
+                self.is_target = True
+
+    def _create_new(self):
+        """
+        Initialize lines for a new makefile with proper structure
+        """
+        self.lines = []
+        self.lines.append('#' * 80 + '\n')
+        self.lines.append('#\n')
+        self.lines.append('# {name}\n'.format(name=self.pkg_name))
+        self.lines.append('#\n')
+        self.lines.append('#' * 80 + '\n')
+        self.lines.append('\n')
+        self.lines.append('\n')
+        self.lines.append('$(eval $(python-package))\n')
+        self.is_target = True
+
+    def _find_variable_line(self, var_name):
+        """
+        Find the line index for a variable, or None if not found
+        """
+        pattern = r'^{prefix}_{var}\s*='.format(
+            prefix=re.escape(self.mk_name),
+            var=re.escape(var_name))
+        for i, line in enumerate(self.lines):
+            if re.match(pattern, line.strip()):
+                return i
+        return None
+
+    def _get_variable(self, var_name):
+        """
+        Get the value of a variable
+        """
+        idx = self._find_variable_line(var_name)
+        if idx is None:
+            return None
+        value = self.lines[idx].partition('=')[2].rstrip('\n')
+        return re.sub(r'[ \t]*\\\n[ \t]*', ' ', value).strip()
+
+    def _find_insertion_point(self, var_name):
+        """
+        Find the appropriate insertion point for a new variable.
+        Uses VARIABLE_ORDER to determine placement.
+        """
+        # Find where this variable should go in the ordering
+        try:
+            var_order_idx = self.VARIABLE_ORDER.index(var_name)
+        except ValueError:
+            for i in range(len(self.lines) - 1, -1, -1):
+                if self.lines[i].strip().startswith('$(eval'):
+                    return i
+            return len(self.lines)
+
+        for check_idx in range(var_order_idx - 1, -1, -1):
+            check_var = self.VARIABLE_ORDER[check_idx]
+            existing_idx = self._find_variable_line(check_var)
+            if existing_idx is not None:
+                return existing_idx + 1
+
+        for i, line in enumerate(self.lines):
+            stripped = line.strip()
+            if stripped and not stripped.startswith('#'):
+                return i
+
+        for i in range(len(self.lines) - 1, -1, -1):
+            if self.lines[i].strip().startswith('$(eval'):
+                return i
+        return len(self.lines)
+
+    def _set_variable(self, var_name, value):
+        """
+        Set a variable value, updating in place if exists
+        """
+        line = '{prefix}_{var} = {value}\n'.format(
+            prefix=self.mk_name,
+            var=var_name,
+            value=value)
+
+        idx = self._find_variable_line(var_name)
+        if value is None:
+            if idx is not None:
+                del self.lines[idx]
+        elif idx is not None:
+            self.lines[idx] = line
+        else:
+            insert_idx = self._find_insertion_point(var_name)
+            self.lines.insert(insert_idx, line)
+
+    @property
+    def version(self):
+        return self._get_variable('VERSION')
+
+    @version.setter
+    def version(self, value):
+        self._set_variable('VERSION', value)
+
+    @property
+    def source(self):
+        return self._get_variable('SOURCE')
+
+    @source.setter
+    def source(self, value):
+        self._set_variable('SOURCE', value)
+
+    @property
+    def site(self):
+        return self._get_variable('SITE')
+
+    @site.setter
+    def site(self, value):
+        self._set_variable('SITE', value)
+
+    @property
+    def setup_type(self):
+        return self._get_variable('SETUP_TYPE')
+
+    @setup_type.setter
+    def setup_type(self, value):
+        self._set_variable('SETUP_TYPE', value)
+
+    @property
+    def license(self):
+        return self._get_variable('LICENSE')
+
+    @license.setter
+    def license(self, value):
+        self._set_variable('LICENSE', value)
+
+    @property
+    def license_files(self):
+        return self._get_variable('LICENSE_FILES')
+
+    @license_files.setter
+    def license_files(self, value):
+        self._set_variable('LICENSE_FILES', value)
+
+    def save(self):
+        """
+        Write the makefile to disk
+        """
+        with self.mk_path.open('w') as f:
+            f.writelines(self.lines)
+
+        action = 'Updating' if self.exists() else 'Creating'
+        print('{action} {file}...'.format(action=action, file=self.mk_path))
+
+
+class ConfigIn:
+    """Manages parsing, updating, and writing of Buildroot Config.in files"""
+
+    def __init__(self, pkg_dir, pkg_name, mk_name):
+        self.pkg_dir = Path(pkg_dir)
+        self.pkg_name = pkg_name
+        self.mk_name = mk_name
+        self.config_path = self.pkg_dir / 'Config.in'
+        self.lines = []
+
+    def exists(self):
+        return self.config_path.is_file()
+
+    def load(self):
+        """
+        Load existing Config.in file into memory
+        """
+        if not self.config_path.is_file():
+            return
+
+        with self.config_path.open('r') as f:
+            self.lines = f.readlines()
+
+    def _create_new(self, buildroot_name, mk_name):
+        """
+        Initialize lines for a new Config.in file
+        """
+        self.lines = []
+        config_line = 'config BR2_PACKAGE_{name}\n'.format(name=mk_name)
+        self.lines.append(config_line)
+        bool_line = '\tbool "{name}"\n'.format(name=buildroot_name)
+        self.lines.append(bool_line)
+        self.lines.append('\thelp\n')
+        self.lines.append('\t  PLACEHOLDER\n')
+
+    def _find_section_indices(self):
+        """
+        Find the indices of key sections in Config.in
+        """
+        config_idx = None
+        bool_idx = None
+        help_idx = None
+
+        for i, line in enumerate(self.lines):
+            stripped = line.strip()
+            if stripped.startswith('config BR2_PACKAGE_'):
+                config_idx = i
+            elif config_idx is not None and stripped.startswith('bool '):
+                bool_idx = i
+            elif bool_idx is not None and stripped.startswith('help'):
+                help_idx = i
+                break
+
+        return config_idx, bool_idx, help_idx
+
+    @property
+    def dependencies(self):
+        """
+        Get list of dependency package names
+        """
+        deps = []
+        config_idx, bool_idx, help_idx = self._find_section_indices()
+
+        if bool_idx is None or help_idx is None:
+            return deps
+
+        for i in range(bool_idx + 1, help_idx):
+            stripped = self.lines[i].strip()
+            if stripped.startswith('select BR2_PACKAGE_'):
+                dep_match = re.match(r'select\s+BR2_PACKAGE_(\S+)', stripped)
+                if dep_match:
+                    dep_name = dep_match.group(1).lower().replace('_', '-')
+                    deps.append(dep_name)
+
+        return deps
+
+    @dependencies.setter
+    def dependencies(self, pkg_req):
+        """
+        Set dependencies, replacing existing ones while preserving non-PyPI deps
+        """
+        if not self.lines:
+            return
+
+        config_idx, bool_idx, help_idx = self._find_section_indices()
+
+        if bool_idx is None or help_idx is None:
+            return
+
+        pending = {'BR2_PACKAGE_' + dep.upper().replace('-', '_') for dep in pkg_req}
+        lines = []
+        for line in self.lines[bool_idx + 1:help_idx]:
+            match = re.match(r'\s*select\s+(BR2_PACKAGE_PYTHON_\w+)(?:\s+(if)\b)?', line)
+            if match:
+                symbol, conditional = match.groups()
+                # Keep manual conditions without adding an unconditional select.
+                if not conditional and symbol not in pending:
+                    continue
+                pending.discard(symbol)
+            lines.append(line)
+
+        for symbol in sorted(pending):
+            lines.append(f'\tselect {symbol} # runtime\n')
+        self.lines[bool_idx + 1:help_idx] = lines
+
+    @property
+    def help_text(self):
+        """
+        Get the help text lines
+        """
+        config_idx, bool_idx, help_idx = self._find_section_indices()
+
+        if help_idx is None:
+            return []
+
+        help_lines = []
+        for i in range(help_idx + 1, len(self.lines)):
+            line = self.lines[i]
+            if line.startswith('\t  '):
+                help_lines.append(line[4:].rstrip('\n'))
+
+        return help_lines
+
+    @help_text.setter
+    def help_text(self, metadata):
+        """
+        Set the help text from metadata
+        """
+        config_idx, bool_idx, help_idx = self._find_section_indices()
+
+        if help_idx is None:
+            return
+
+        md_info = metadata['info']
+        help_lines = textwrap.wrap(md_info['summary'], 62,
+                                   initial_indent='\t  ',
+                                   subsequent_indent='\t  ')
+
+        if help_lines and help_lines[-1][-1] != '.':
+            help_lines[-1] += '.'
+
+        home_page = md_info.get('home_page', None)
+        if not home_page:
+            project_urls = md_info.get('project_urls', None)
+            if project_urls:
+                home_page = project_urls.get('Homepage', None)
+
+        if home_page:
+            help_lines.append('')
+            help_lines.append('\t  ' + home_page)
+
+        help_lines = [x + '\n' for x in help_lines]
+
+        new_lines = self.lines[:help_idx + 1]
+        new_lines.extend(help_lines)
+        self.lines = new_lines
+
+    def save(self):
+        """
+        Write Config.in file to disk
+        """
+        with self.config_path.open('w') as f:
+            f.writelines(self.lines)
+
+        action = 'Updating' if self.exists() else 'Creating'
+        print('{action} {file}...'.format(action=action, file=self.config_path))
+
+
+class Hash:
+    """Manage the source and license checksums in a Buildroot .hash file."""
+
+    def __init__(self, pkg_dir, pkg_name):
+        self.hash_path = Path(pkg_dir) / (pkg_name + '.hash')
+        self.license_hashes = {}
+
+    def load(self, license_files):
+        # Identify license hashes by filename, not by the preceding comment.
+        self.license_hashes.clear()
+        if not self.hash_path.is_file():
+            return
+
+        with self.hash_path.open() as f:
+            for line in f:
+                fields = line.split()
+                if len(fields) == 3 and fields[0] == 'sha256' and fields[2] in license_files:
+                    self.license_hashes[fields[2]] = fields[1]
+
+    @staticmethod
+    def sha256(path):
+        digest = hashlib.sha256()
+        with open(path, 'rb') as f:
+            for data in iter(lambda: f.read(BUF_SIZE), b''):
+                digest.update(data)
+        return digest.hexdigest()
+
+    def update_licenses(self, license_files, tmp_extract):
+        """Refresh the license hashes and report whether they changed."""
+        hashes = {name: self.sha256(Path(tmp_extract) / name) for name in license_files}
+        if hashes == self.license_hashes:
+            return False
+
+        # Preserve the original order if only the contents changed.
+        if hashes.keys() == self.license_hashes.keys():
+            self.license_hashes.update(hashes)
+        else:
+            self.license_hashes = dict(sorted(hashes.items()))
+        return True
+
+    def save(self, filename, digests, metadata_url):
+        lines = []
+        methods = [method for method in ('md5', 'sha256') if digests and digests.get(method)]
+        if methods:
+            lines.append('# {} from {}\n'.format(', '.join(methods), metadata_url))
+            for method in methods:
+                lines.append(f'{method}  {digests[method]}  {filename}\n')
+
+        if self.license_hashes:
+            lines.append('# Locally computed sha256 checksums\n')
+            for name, digest in self.license_hashes.items():
+                lines.append(f'sha256  {digest}  {name}\n')
+
+        action = 'Updating' if self.hash_path.is_file() else 'Creating'
+        print('{action} {file}...'.format(action=action, file=self.hash_path))
+        with self.hash_path.open('w') as f:
+            f.writelines(lines)
+
+
 class BuildrootPackage():
     """This class's methods are not meant to be used individually please
     use them in the correct order:
@@ -194,7 +650,7 @@ class BuildrootPackage():
     def __init__(self, real_name, pkg_folder):
         self.real_name = real_name
         self.buildroot_name = pkg_buildroot_name(self.real_name)
-        self.pkg_dir = os.path.join(pkg_folder, self.buildroot_name)
+        self.pkg_dir = Path(pkg_folder) / self.buildroot_name
         self.mk_name = self.buildroot_name.upper().replace('-', '_')
         self.as_string = None
         self.md5_sum = None
@@ -210,7 +666,9 @@ class BuildrootPackage():
         self.filename = None
         self.url = None
         self.version = None
-        self.license_files = []
+        self.makefile = Makefile(self.pkg_dir, self.buildroot_name, self.mk_name)
+        self.hashfile = Hash(self.pkg_dir, self.buildroot_name)
+        self.config_in = ConfigIn(self.pkg_dir, self.buildroot_name, self.mk_name)
 
     def fetch_package_info(self):
         """
@@ -312,43 +770,35 @@ class BuildrootPackage():
         tmp_path -- directory where you want the package to be extracted
         """
         as_file = io.BytesIO(self.as_string)
+        tmp_path = Path(tmp_path)
+        tmp_pkg = tmp_path / self.buildroot_name
+
         if self.filename[-3:] == 'zip':
             with zipfile.ZipFile(as_file) as as_zipfile:
-                tmp_pkg = os.path.join(tmp_path, self.buildroot_name)
                 try:
-                    os.makedirs(tmp_pkg)
-                except OSError as exception:
-                    if exception.errno != errno.EEXIST:
-                        print("ERROR: ", exception.strerror, file=sys.stderr)
-                        return
-                    print('WARNING:', exception.strerror, file=sys.stderr)
+                    tmp_pkg.mkdir(parents=True, exist_ok=False)
+                except FileExistsError:
+                    print('WARNING: Directory exists', file=sys.stderr)
                     print('Removing {pkg}...'.format(pkg=tmp_pkg))
                     shutil.rmtree(tmp_pkg)
-                    os.makedirs(tmp_pkg)
+                    tmp_pkg.mkdir(parents=True)
                 self.check_archive(as_zipfile.namelist())
                 as_zipfile.extractall(tmp_pkg)
                 pkg_filename = self.filename.split(".zip")[0]
         else:
             with tarfile.open(fileobj=as_file) as as_tarfile:
-                tmp_pkg = os.path.join(tmp_path, self.buildroot_name)
                 try:
-                    os.makedirs(tmp_pkg)
-                except OSError as exception:
-                    if exception.errno != errno.EEXIST:
-                        print("ERROR: ", exception.strerror, file=sys.stderr)
-                        return
-                    print('WARNING:', exception.strerror, file=sys.stderr)
+                    tmp_pkg.mkdir(parents=True, exist_ok=False)
+                except FileExistsError:
+                    print('WARNING: Directory exists', file=sys.stderr)
                     print('Removing {pkg}...'.format(pkg=tmp_pkg))
                     shutil.rmtree(tmp_pkg)
-                    os.makedirs(tmp_pkg)
+                    tmp_pkg.mkdir(parents=True)
                 self.check_archive(as_tarfile.getnames())
                 as_tarfile.extractall(tmp_pkg)
                 pkg_filename = self.filename.split(".tar")[0]
 
-        tmp_extract = '{folder}/{name}'
-        self.tmp_extract = tmp_extract.format(
-            folder=tmp_pkg,
-            name=pkg_filename)
+        self.tmp_extract = str(tmp_pkg / pkg_filename)
 
     def load_metadata(self):
         """
@@ -384,8 +834,7 @@ class BuildrootPackage():
             try:
                 dist = importlib.metadata.Distribution.at(metadata)
                 self.metadata_name = dist.name
-                if dist.requires:
-                    self.setup_metadata['install_requires'] = dist.requires
+                self.setup_metadata['install_requires'] = dist.requires or []
             finally:
                 shutil.rmtree(metadata)
         finally:
@@ -428,102 +877,47 @@ class BuildrootPackage():
         finally:
             os.chdir(current_dir)
 
-    def get_requirements(self, pkg_folder):
+    def package_exists(self):
         """
-        Retrieve dependencies from the metadata found in the setup.py script of
-        a pypi package.
-
-        Keyword Arguments:
-        pkg_folder -- location of the already created packages
+        Check if the package already exists
         """
+        return self.pkg_dir.is_dir() and self.makefile.exists()
+
+    def get_requirements(self, pkg_folder):
+        """Collect runtime dependencies and return the missing PyPI packages."""
         if 'install_requires' not in self.setup_metadata:
             self.pkg_req = None
             return set()
-        self.pkg_req = set()
-        extra_re = re.compile(r'''extra\s*==\s*("([^"]+)"|'([^']+)')''')
-        for req in self.setup_metadata['install_requires']:
-            if not extra_re.search(req):
-                self.pkg_req.add(req)
-        self.pkg_req = [re.sub(r'([-.\w]+).*', r'\1', req)
-                        for req in self.pkg_req]
-
-        # get rid of commented lines and also strip the package strings
-        self.pkg_req = {item.strip() for item in self.pkg_req
-                        if len(item) > 0 and item[0] != '#'}
-
-        req_not_found = self.pkg_req
-        self.pkg_req = list(map(pkg_buildroot_name, self.pkg_req))
-        pkg_tuples = list(zip(req_not_found, self.pkg_req))
-        # pkg_tuples is a list of tuples that looks like
-        # ('werkzeug','python-werkzeug') because I need both when checking if
-        # dependencies already exist or are already in the download list
-        req_not_found = set(
-            pkg[0] for pkg in pkg_tuples
-            if not os.path.isdir(pkg[1])
-            )
-        return req_not_found
-
-    def __create_mk_header(self):
-        """
-        Create the header of the <package_name>.mk file
-        """
-        header = ['#' * 80 + '\n']
-        header.append('#\n')
-        header.append('# {name}\n'.format(name=self.buildroot_name))
-        header.append('#\n')
-        header.append('#' * 80 + '\n')
-        header.append('\n')
-        return header
-
-    def __create_mk_download_info(self):
-        """
-        Create the lines referring to the download information of the
-        <package_name>.mk file
-        """
-        lines = []
-        version_line = '{name}_VERSION = {version}\n'.format(
-            name=self.mk_name,
-            version=self.version)
-        lines.append(version_line)
 
-        if self.buildroot_name != self.real_name:
-            targz = self.filename.replace(
-                self.version,
-                '$({name}_VERSION)'.format(name=self.mk_name))
-            targz_line = '{name}_SOURCE = {filename}\n'.format(
-                name=self.mk_name,
-                filename=targz)
-            lines.append(targz_line)
-
-        if self.filename not in self.url:
-            # Sometimes the filename is in the url, sometimes it's not
-            site_url = self.url
-        else:
-            site_url = self.url[:self.url.find(self.filename)]
-        site_line = '{name}_SITE = {url}'.format(name=self.mk_name,
-                                                 url=site_url)
-        site_line = site_line.rstrip('/') + '\n'
-        lines.append(site_line)
-        return lines
-
-    def __create_mk_setup(self):
-        """
-        Create the line referring to the setup method of the package of the
-        <package_name>.mk file
+        requirements = {}
+        manual = set()
+        for spec in self.setup_metadata['install_requires']:
+            spec = spec.strip()
+            if not spec or spec.startswith('#'):
+                continue
+            try:
+                req = Requirement(spec)
+            except InvalidRequirement as error:
+                print(f'WARNING: Invalid requirement: {error}')
+                self.pkg_req = None
+                return set()
+            pkg = pkg_buildroot_name(req.name)
+            if req.marker:
+                # Do not use the build machine's architecture or kernel.
+                if re.search(r'\bplatform_(machine|release|version)\b', str(req.marker)):
+                    print(f'WARNING: Check target-specific requirement manually: {req}')
+                    manual.add(pkg)
+                    continue
+                if not req.marker.evaluate(marker_environment()):
+                    continue
+            requirements[pkg] = req.name
 
-        There are two things you can use to make an installer
-        for a python package: distutils or setuptools
-        distutils comes with python but does not support dependencies.
-        distutils is mostly still there for backward support.
-        setuptools is what smart people use,
-        but it is not shipped with python :(
-        """
-        lines = []
-        setup_type_line = '{name}_SETUP_TYPE = {method}\n'.format(
-            name=self.mk_name,
-            method=self.setup_metadata['method'])
-        lines.append(setup_type_line)
-        return lines
+        self.pkg_req = set(requirements)
+        if manual:
+            self.config_in.load()
+            self.pkg_req.update(manual.intersection(self.config_in.dependencies))
+        return {name for pkg, name in requirements.items()
+                if not (Path(pkg_folder) / pkg).is_dir()}
 
     def __get_license_names(self, license_files):
         """
@@ -591,167 +985,84 @@ class BuildrootPackage():
 
         return license_line
 
-    def __create_mk_license(self):
-        """
-        Create the lines referring to the package's license information of the
-        <package_name>.mk file
-
-        The license's files are found by searching the package (case insensitive)
-        for files named license, license.txt etc. If more than one license file
-        is found, the user is asked to select which ones he wants to use.
-        """
-        lines = []
+    def __find_license_files(self, existing_files):
+        # Keep manually selected files, including names the scanner doesn't know.
+        root = Path(self.tmp_extract)
+        files = [name for name in existing_files if (root / name).is_file()]
+        if files and files == existing_files:
+            return files
 
         filenames = ['LICENCE', 'LICENSE', 'LICENSE.MD', 'LICENSE.RST',
                      'LICENCE.TXT', 'LICENSE.TXT', 'COPYING', 'COPYING.TXT']
-        self.license_files = list(find_file_upper_case(filenames, self.tmp_extract))
-
-        lines.append(self.__get_license_names(self.license_files))
-
-        license_files = [license.replace(self.tmp_extract, '')[1:]
-                         for license in self.license_files]
-        if len(license_files) > 0:
-            if len(license_files) > 1:
-                print('More than one file found for license:',
-                      ', '.join(license_files))
-            license_files = [filename
-                             for index, filename in enumerate(license_files)]
-            license_file_line = ('{name}_LICENSE_FILES ='
-                                 ' {files}\n'.format(
-                                     name=self.mk_name,
-                                     files=' '.join(license_files)))
-            lines.append(license_file_line)
-        else:
-            print('WARNING: No license file found,'
-                  ' please specify it manually afterwards')
-            license_file_line = '# No license file found\n'
-
-        return lines
+        for path in find_file_upper_case(filenames, root):
+            name = str(Path(path).relative_to(root))
+            if name not in files:
+                files.append(name)
 
-    def __create_mk_requirements(self):
-        """
-        Create the lines referring to the dependencies of the of the
-        <package_name>.mk file
-
-        Keyword Arguments:
-        pkg_name -- name of the package
-        pkg_req -- dependencies of the package
-        """
-        lines = []
-        dependencies_line = ('{name}_DEPENDENCIES ='
-                             ' {reqs}\n'.format(
-                                 name=self.mk_name,
-                                 reqs=' '.join(self.pkg_req)))
-        lines.append(dependencies_line)
-        return lines
+        if len(files) > 1:
+            print('More than one file found for license:', ', '.join(files))
+        elif not files:
+            print('WARNING: No license file found, please specify it manually afterwards')
+        return files
 
     def create_package_mk(self):
         """
-        Create the lines corresponding to the <package_name>.mk file
+        Create the .mk file
         """
-        pkg_mk = '{name}.mk'.format(name=self.buildroot_name)
-        path_to_mk = os.path.join(self.pkg_dir, pkg_mk)
-        print('Creating {file}...'.format(file=path_to_mk))
-        lines = self.__create_mk_header()
-        lines += self.__create_mk_download_info()
-        lines += self.__create_mk_setup()
-        lines += self.__create_mk_license()
+        self.makefile.load()
+        self.makefile.version = self.version
 
-        lines.append('\n')
-        lines.append('$(eval $(python-package))')
-        lines.append('\n')
-        with open(path_to_mk, 'w') as mk_file:
-            mk_file.writelines(lines)
+        if self.buildroot_name != self.real_name:
+            targz = self.filename.replace(
+                self.version,
+                '$({name}_VERSION)'.format(name=self.mk_name))
+            self.makefile.source = targz
 
-    def create_hash_file(self):
-        """
-        Create the lines corresponding to the <package_name>.hash files
-        """
-        pkg_hash = '{name}.hash'.format(name=self.buildroot_name)
-        path_to_hash = os.path.join(self.pkg_dir, pkg_hash)
-        print('Creating {filename}...'.format(filename=path_to_hash))
-        lines = []
-        if self.used_url['digests']['md5'] and self.used_url['digests']['sha256']:
-            hash_header = '# md5, sha256 from {url}\n'.format(
-                url=self.metadata_url)
-            lines.append(hash_header)
-            hash_line = '{method}  {digest}  {filename}\n'.format(
-                method='md5',
-                digest=self.used_url['digests']['md5'],
-                filename=self.filename)
-            lines.append(hash_line)
-            hash_line = '{method}  {digest}  {filename}\n'.format(
-                method='sha256',
-                digest=self.used_url['digests']['sha256'],
-                filename=self.filename)
-            lines.append(hash_line)
-
-        if self.license_files:
-            lines.append('# Locally computed sha256 checksums\n')
-        for license_file in self.license_files:
-            sha256 = hashlib.sha256()
-            with open(license_file, 'rb') as lic_f:
-                while True:
-                    data = lic_f.read(BUF_SIZE)
-                    if not data:
-                        break
-                    sha256.update(data)
-            hash_line = '{method}  {digest}  {filename}\n'.format(
-                method='sha256',
-                digest=sha256.hexdigest(),
-                filename=license_file.replace(self.tmp_extract, '')[1:])
-            lines.append(hash_line)
-
-        with open(path_to_hash, 'w') as hash_file:
-            hash_file.writelines(lines)
-
-    def create_config_in(self):
-        """
-        Creates the Config.in file of a package
-        """
-        path_to_config = os.path.join(self.pkg_dir, 'Config.in')
-        print('Creating {file}...'.format(file=path_to_config))
-        lines = []
-        config_line = 'config BR2_PACKAGE_{name}\n'.format(
-            name=self.mk_name)
-        lines.append(config_line)
-
-        bool_line = '\tbool "{name}"\n'.format(name=self.buildroot_name)
-        lines.append(bool_line)
-        if self.pkg_req:
-            self.pkg_req.sort()
-            for dep in self.pkg_req:
-                dep_line = '\tselect BR2_PACKAGE_{req} # runtime\n'.format(
-                    req=dep.upper().replace('-', '_'))
-                lines.append(dep_line)
-
-        lines.append('\thelp\n')
-
-        md_info = self.metadata['info']
-        help_lines = textwrap.wrap(md_info['summary'], 62,
-                                   initial_indent='\t  ',
-                                   subsequent_indent='\t  ')
+        if self.filename not in self.url:
+            site_url = self.url
+        else:
+            site_url = self.url[:self.url.find(self.filename)]
+        self.makefile.site = site_url.rstrip('/')
 
-        # make sure a help text is terminated with a full stop
-        if help_lines[-1][-1] != '.':
-            help_lines[-1] += '.'
+        self.makefile.setup_type = self.setup_metadata['method']
 
-        home_page = md_info.get('home_page', None)
+        existing_files = (self.makefile.license_files or '').split()
+        license_files = self.__find_license_files(existing_files)
+        self.hashfile.load(existing_files)
+        hashes_changed = self.hashfile.update_licenses(license_files, self.tmp_extract)
+        if not existing_files or existing_files != license_files or hashes_changed:
+            license_line = self.__get_license_names([Path(self.tmp_extract) / name for name in license_files])
+            if license_line:
+                self.makefile.license = license_line.split('=', 1)[1].strip()
 
-        if not home_page:
-            project_urls = md_info.get('project_urls', None)
-            if project_urls:
-                home_page = project_urls.get('Homepage', None)
+        if existing_files != license_files:
+            self.makefile.license_files = ' '.join(license_files) or None
 
-        if home_page:
-            # \t + two spaces is 3 char long
-            help_lines.append('')
-            help_lines.append('\t  ' + home_page)
-            help_lines = [x + '\n' for x in help_lines]
-            lines += help_lines
+        self.makefile.save()
 
-        with open(path_to_config, 'w') as config_file:
-            config_file.writelines(lines)
+    def create_hash_file(self):
+        """
+        Create or update the <package_name>.hash file.
+        """
+        self.hashfile.save(self.filename, self.used_url['digests'], self.metadata_url)
+
+    def create_or_update_config_in(self):
+        """
+        Creates or updates the Config.in file
+        """
+        if self.config_in.exists():
+            self.config_in.load()
+            if self.pkg_req is not None:
+                self.config_in.dependencies = self.pkg_req
+                self.config_in.save()
+            else:
+                print('Config.in already exists, no dependencies to update')
+        else:
+            self.config_in._create_new(self.buildroot_name, self.mk_name)
+            if self.pkg_req:
+                self.config_in.dependencies = self.pkg_req
+            self.config_in.help_text = self.metadata
+            self.config_in.save()
 
 
 def main():
@@ -810,6 +1121,7 @@ def main():
 
             # Loading the package install info from the package
             package.load_pyproject()
+            metadata_loaded = True
             try:
                 package.load_metadata()
             except ImportError as err:
@@ -822,38 +1134,48 @@ def main():
                 print('Error: Could not install package {pkg}: {error}'.format(
                     pkg=package.real_name, error=error))
                 continue
+            except BackendUnavailable as error:
+                print('WARNING: Could not load metadata: {msg}'.format(msg=error.message))
+                if error.traceback:
+                    print(error.traceback)
+                print('WARNING: Continuing with limited information, dependencies may be incomplete')
+                metadata_loaded = False
+            except ValueError as error:
+                print('WARNING: Could not load metadata: {error}'.format(error=str(error)))
+                traceback.print_exc()
+                print('WARNING: Continuing with limited information, dependencies may be incomplete')
+                metadata_loaded = False
+
+            if metadata_loaded:
+                req_not_found = package.get_requirements(pkg_folder)
+                req_not_found = req_not_found.difference(packages)
+
+                packages += req_not_found
+                if req_not_found:
+                    print('Added packages \'{pkgs}\' as dependencies of {pkg}'
+                          .format(pkgs=", ".join(req_not_found),
+                                  pkg=package.buildroot_name))
+            else:
+                print('WARNING: Skipping dependency detection due to metadata load failure')
 
-            # Package requirement are an argument of the setup function
-            req_not_found = package.get_requirements(pkg_folder)
-            req_not_found = req_not_found.difference(packages)
-
-            packages += req_not_found
-            if req_not_found:
-                print('Added packages \'{pkgs}\' as dependencies of {pkg}'
-                      .format(pkgs=", ".join(req_not_found),
-                              pkg=package.buildroot_name))
-            print('Checking if package {name} already exists...'.format(
-                name=package.pkg_dir))
-            try:
-                os.makedirs(package.pkg_dir)
-            except OSError as exception:
-                if exception.errno != errno.EEXIST:
-                    print("ERROR: ", exception.message, file=sys.stderr)
-                    continue
-                print('Error: Package {name} already exists'
-                      .format(name=package.pkg_dir))
-                del_pkg = input(
-                    'Do you want to delete existing package ? [y/N]')
-                if del_pkg.lower() == 'y':
-                    shutil.rmtree(package.pkg_dir)
-                    os.makedirs(package.pkg_dir)
-                else:
+            pkg_exists = package.package_exists()
+
+            if pkg_exists:
+                print('Package {name} exists, updating...'.format(
+                    name=package.pkg_dir))
+            else:
+                print('Creating package {name}...'.format(
+                    name=package.pkg_dir))
+                try:
+                    package.pkg_dir.mkdir(parents=True, exist_ok=False)
+                except FileExistsError:
+                    print("ERROR: Directory exists", file=sys.stderr)
                     continue
-            package.create_package_mk()
 
+            package.create_package_mk()
             package.create_hash_file()
+            package.create_or_update_config_in()
 
-            package.create_config_in()
             print("NOTE: Remember to also make an update to the DEVELOPERS file")
             print("      and include an entry for the pkg in packages/Config.in")
             print()
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
