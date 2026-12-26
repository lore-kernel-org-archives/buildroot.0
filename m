Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724B5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=riSFNhsm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqbfhIm+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B63880A48;
	Sat, 26 Dec 2026 11:42:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SkrV95IEvhDt; Sat, 26 Dec 2026 11:42:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D2C5380AD6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285344;
	b=GcyWff+JsHhZ2zq9EIovNvup34AcpZ9ltF/RA6jUjkHR9AbhvGKt0B9DQkdIgxnwzgto
	 ZPuIZvJUS3ZK6vW4SmO/lyRmVOECMGd/YIMHWP3StXOo85fAkeaBl9BnS934rRvADuJAm
	 01I5TkGNa3ROYlBygsTbhdkZexgFs7J+CgAfFhs1SXd1rP1RcnD3wA7PgtuWueGdDcLCP
	 eu7/Qnfc5T7UXEJy6dqlQvFgFwG20iDwJLJWFhcSMUV+IoQyP2JCh4llzFR+0N7Se43O+
	 C3hp//UYSXMFL1iiW+B1BSwLWwzYBsE4IpKeIFAAlfa/YjULC8aPI8hnDazHnmZdIZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=PVg7aH6v16uhLae5aRdxNszBQ7VzUSSMn7ZoMTxjl6w=;
	b=DhkyzqLXG9D4nA77o/K51PTItd5bo8+30Plqcs5sUH5BNOxoVVjDWQWBqFq3gmU+Loy0
	 cUooYiIyjwM3wd7NOOlvyh/Qve0mHTFjjuZYvwMSe28rDVzSn5zQSNnfuXy60N55AAiYf
	 iUM6qM8VQfiYNkVwTzF2kr7XQuIEZJxAtTKelFucKTWCpt+TU+XUmbaTAy2YmWr3LKv17
	 OypkusC0zKN5Zz/yygTsTibEcgyO4a5J3JwzTrQ/+2oHHo/VpNY/LD4c3NzXTAUUeyQTM
	 djIBZFrOXVWSrg7zI4sbaQFWK7eFvFwYVpcrCEpfF6znKhUANKaPVOS7LpZof/C7EFQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285343;
	bh=PVg7aH6v16uhLae5aRdxNszBQ7VzUSSMn7ZoMTxjl6w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=riSFNhsmGPklY6pvJMRH2x2Ajgjb6oXQWqNtDawxzEQboq7BTwQAPCcKkAgY/mmsT
	 /RBoLMliorjgmmZI+dip8SWkhpKRLwHlaQVsHUAgx5/s7VqbqdA9ObI/zexMo4aLCg
	 uGLlTBu8dJjdjLat+bJh9SxAFOIZvHqalru9cg/KJWCd4DOhQlF/CAv6NyMOf2F0kT
	 FcoN56VbztlfnNOwgMBMv2K4hTGeZspVelkwrlExL3ydL0shCknQJn7eJDbRxYe21o
	 c6pjCInCdDOgL7ZTNGkkiS1bGhThosqz3YZJ3miOPECYXkFuu9t4JKz66+b1GzIkMV
	 qE3Cq3ThtWybw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2C5380AD6;
	Sat, 26 Dec 2026 11:42:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 79BF32FE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:42:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6B0ED40642
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:42:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vdmzo_7VsD66 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:42:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1D6DE405E8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aqbfhIm+
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D6DE405E8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:42:19 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso517848f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 03:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798285338; x=1798890138; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HQuKcmEzESNmANeGsxHnXv1trkNIPFl8drwoxToTgzc=;
 b=aqbfhIm+MUteBb1c9YtiwJFcy8syptT7nml+w6/vLD8CVfXr+H5sLtkKj++8FQq8Jv
 xkQL/IgUnPLMnzBh91vq2/FVW2PTr0EI5m9v20M0+g1xsECCshlKwfFWOjJZF1jJFfpK
 dqE+0nLeJPchBiS8xf0nmLuDetrVXc9YgrITjpE+geGSCdEgYr04trOA49S/pHxDsp4z
 0D29U2dO4XZqEjlxmRsrM4svu49GqUzZE9zV2qeieoizWm5Sbo8reL/GHuYcNHV4JDnd
 X+PvXuA414Wp7kcKqth34hjnL0lxoa8RKcCkdNRh1opjpU16YUC8QkZGXjh86bTI8IGf
 MZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798285338; x=1798890138;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HQuKcmEzESNmANeGsxHnXv1trkNIPFl8drwoxToTgzc=;
 b=HrfuVBlV29R7cnwVhS7SFmMsYxZm7cYmtdUiGmt21ODUlfNLsLg7WTxIJ2asavfl6K
 0bAzodP+0LS+R8/iJRapYJt1G1YswUhBuFz/YiU/XqWKgkv5pjQlxtO4yE6wXEuCq3cR
 FW7prVzA2Ayw3T2RYHw9X2s0QAsqOqCzhhIjBC1rWRJ5dZMsnzoF276K9azqsGK6xZAJ
 YjQzVxx+qPOc8WikIHfhXjzYvUYyGkunC7aViScvN+XrIE6xFfdM4j5LyNXmbq8zuCon
 MoEhGXyb9ELvxlVFLskBNKsy9IIVCBTajwBwd0rPViKmskBNmN6RMNjTfDVYD2vSGuCV
 4m9w==
X-Gm-Message-State: AB4q+uGz6fbhhBiidIT3sbSfWq8e0VSYLoLhMgWfhEZiDrSlT5uuEEo2
 VgXnMfitmrbcHBqS/2TNLikQxXzPpVEfUAsqaoOtEEzqxZsGDSw8Yf6tp9FltZcp
X-Gm-Gg: AZFdTZcmmXYvx+82MbaOmfr9ELYR3dXGkh3R/wOQR6oN4BRjSrs2hMNbExC5rOUo1wB
 0ada9zZWHQJdcQhIm2xOZlEvhwg0UWx2usC4HNFBy+IKk7IT2eFTeduIBT/WYO3byRyrA1WKM1e
 tjLp18nH3S5bhE8G7Nz10IZlDoRXDGhg8A7nKr12AXtk/zmF9WVDU4eYXs+0izd7jQjnqagbQUu
 aAbEFvktP91DMbeSbUYF77tkgYmICwtoPeb4Tkefq5yfjpyjK4EKEd+nyGb7Zxa+Ch5rvaZZ2ME
 fxLWRoguZtUhSqnI//Cj3UiyVZsrQ5RNiQmYxW/OK75EasEDC/510rPcciAwb8Z+H6EDvymQpqp
 LCdy+BXEQAQU+FL9NYvwyS6Gur0ESLe9VgmvXpT8LbnwNLXyA2PNRA2PfDU8K46sEeBfD+DS7xC
 SCwEAI0kiGPpfTtt25go4RJRHo+dVuYSt06cWNEESo/NCuMoz86hljFL4dpyCWqtZrBrKcf+EbT
 GamKlpnLCK4nsZMIw003cbWozH4ZBSZQonbKymSAH614eRpKQSDRacdNvWcz7DQMUOTQe+3CovO
 qeIwJPGKZQkWafeJRs1SqNqlN6ka964nGoV8A36IBQymxrHXMooqJhdZqkGAv80Zao06wnHD86z
 CiHnpzTMtarGXmMli6g==
X-Received: by 2002:a05:600c:3042:b0:4bd:9cbc:bd0 with SMTP id
 5b1f17b1804b1-4bdcf8b0c09mr150604885e9.19.1798285337808; 
 Sat, 26 Dec 2026 03:42:17 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5598671sm524277275e9.9.2026.12.26.03.42.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:42:17 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Colin Foster <colin.foster@in-advantage.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 12:42:15 +0100
Message-ID: <20261226114215.2918427-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121203726.3858693-1-angelo.compagnucci@gmail.com>
References: <20261121203726.3858693-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4] support/testing/run-tests: run tests from
 br2-external
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Colin Foster <colin.foster@in-advantage.com>

The BR2_EXTERNAL variable can be used to keep customizations outside of
Buildroot. There was no support for writing tests in those external
environments.

When the BR2_EXTERNAL environment variable is set, run-tests now also
uses the support/testing directory of each br2-external. nose2 only
discovers the tests of one directory, so run it once for Buildroot and
once for each br2-external.

The tests of a br2-external must be in a Python package with its own
name, as "tests" is the one of Buildroot. Document it in the manual.

Signed-off-by: Colin Foster <colin.foster@in-advantage.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - simpler approach: run nose2 on each br2-external, with its own
    discovery. Drop the os.walk(), PYTHONPATH and pkgutil.extend_path()
    [Thomas Petazzoni]
  - the br2-external tests need their own package name, a name used
    twice is now an error [Giulio Benetti]
  - merge the cases with and without external tests [Thomas Petazzoni]
  - move the documentation to the br2-external chapter
    [Thomas Petazzoni]
  - use Co-developed-by

Changes v2 -> v3:
  - new approach: instead of copying all the tests to a temporary
    folder, merge the tests of the br2-externals in the tests package
    with pkgutil.extend_path()
  - drop patch 1/3 (try block) and patch 2/3 (temporary folder), not
    needed anymore
  - document the feature in the manual
  - rebase on master, drop RFC

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261121203726.3858693-1-angelo.compagnucci@gmail.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20240103002810.1055951-2-colin.foster@in-advantage.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20240103002810.1055951-3-colin.foster@in-advantage.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20240103002810.1055951-4-colin.foster@in-advantage.com/

 docs/manual/contribute.adoc           |  1 +
 docs/manual/customize-outside-br.adoc | 29 ++++++++++++++++++++++++++
 support/testing/run-tests             | 30 ++++++++++++++++++++-------
 3 files changed, 53 insertions(+), 7 deletions(-)

diff --git a/docs/manual/contribute.adoc b/docs/manual/contribute.adoc
index 6ac75fb66a..8ac7c1db07 100644
--- a/docs/manual/contribute.adoc
+++ b/docs/manual/contribute.adoc
@@ -568,6 +568,7 @@ Following pastebin services are known to work correctly:
 - https://gist.github.com/
 - https://paste.sr.ht/
 
+[[runtime-tests]]
 === Using the runtime tests framework
 
 Buildroot includes a run-time testing framework built upon Python
diff --git a/docs/manual/customize-outside-br.adoc b/docs/manual/customize-outside-br.adoc
index d8937888ba..f61b237195 100644
--- a/docs/manual/customize-outside-br.adoc
+++ b/docs/manual/customize-outside-br.adoc
@@ -237,6 +237,35 @@ Additional Linux kernel extensions (see xref:linux-kernel-ext[]) can
 be added by storing them in the `linux/` directory at the root of a
 br2-external tree.
 
+===== Runtime tests
+
+Test cases for the runtime tests framework (see xref:runtime-tests[]) can
+be added in the `support/testing/` directory of a br2-external tree. Put
+them in a Python package with its own name, not `tests`, which is the one
+of Buildroot:
+
+----
+support/testing/tests_bar_42/__init__.py
+support/testing/tests_bar_42/test_pkg_1.py
+----
+
+When the `BR2_EXTERNAL` environment variable is set, `run-tests` also
+lists and runs these test cases:
+
+----
+$ export BR2_EXTERNAL=/path/to/br2-ext-tree
+$ support/testing/run-tests -l
+$ support/testing/run-tests -d dl -o output_folder tests_bar_42.test_pkg_1.TestPkg1
+----
+
+The build of a test case does not use the `BR2_EXTERNAL` environment
+variable. If it needs the br2-external tree, the test class must list it:
+
+----
+class TestPkg1(infra.basetest.BRTest):
+    br2_external = [os.path.join(os.path.dirname(__file__), "../../..")]
+----
+
 ===== Example layout
 
 Here is an example layout using all features of br2-external (the sample
diff --git a/support/testing/run-tests b/support/testing/run-tests
index f0c1cc782a..037bd6d65f 100755
--- a/support/testing/run-tests
+++ b/support/testing/run-tests
@@ -11,6 +11,22 @@ from infra.basetest import BRTestSettings
 import infra
 
 
+def external_test_dirs():
+    """Return the support/testing directories of the br2-externals."""
+    externals = os.getenv("BR2_EXTERNAL", "").replace(":", " ").split()
+    test_dirs = [os.path.join(os.path.abspath(e), "support/testing") for e in externals]
+    return [d for d in test_dirs if os.path.isdir(d)]
+
+
+def run_nose2(nose2_args, test_dirs, **kwargs):
+    """Run nose2 on each directory, as it only discovers the tests of one."""
+    ok = True
+    for test_dir in test_dirs:
+        ret = nose2.discover(argv=nose2_args + ["-s", test_dir], exit=False, **kwargs)
+        ok &= ret.result.wasSuccessful()
+    return 0 if ok else 1
+
+
 def main():
     parser = argparse.ArgumentParser(description='Run Buildroot tests')
     parser.add_argument('testname', nargs='*',
@@ -43,20 +59,19 @@ def main():
 
     script_path = os.path.realpath(__file__)
     test_dir = os.path.dirname(script_path)
+    ext_test_dirs = external_test_dirs()
 
     if args.list:
         print("List of tests")
         nose2_args = [
             script_path,
-            "-s", test_dir,
             "-v",
             "--collect-only"
         ]
         if args.debug:
             nose2_args += ["--log-level", "debug"]
-        nose2.discover(argv=nose2_args,
-                       plugins=["nose2.plugins.collect"])
-        return 0
+        return run_nose2(nose2_args, [test_dir] + ext_test_dirs,
+                         plugins=["nose2.plugins.collect"])
 
     if args.download is None:
         args.download = os.getenv("BR2_DL_DIR")
@@ -132,16 +147,17 @@ def main():
 
     nose2_args = ["-v",
                   "-N", str(args.testcases),
-                  "-s", test_dir,
                   "-c", os.path.join(test_dir, "conf/unittest.cfg")]
 
     if args.debug:
         nose2_args += ["--log-level", "debug"]
 
     if args.testname:
-        nose2_args += args.testname
+        # Let nose2 import the tests of the br2-externals by name
+        sys.path += ext_test_dirs
+        return run_nose2(nose2_args + args.testname, [test_dir])
 
-    nose2.discover(argv=nose2_args)
+    return run_nose2(nose2_args, [test_dir] + ext_test_dirs)
 
 
 if __name__ == "__main__":
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
