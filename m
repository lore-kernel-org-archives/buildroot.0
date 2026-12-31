Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FFC606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YXRuC6Ft
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 00FB340651;
	Thu, 31 Dec 2026 15:00:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eCn5mOhRqF9c; Thu, 31 Dec 2026 15:00:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A558D4062C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798729239;
	b=nQkzW87LuXEone3AjhwMq2K4Pj9fyB4CiXPE6AMwByMIaW7P9ylEOPjvxYK/2IcFhP2f
	 /cA0Q+wriJ6iClMwy/lrPpYO71Tgk0Mn6nnabPKfJtEgi4vp1FAyTX8ILn+KpyYsKgufi
	 NqpqeeViDRd1+P9FTuBdKpl5x4aJ9nWTQ9i1HLz9Jp1+NKFC6awVsIA1rxqOidGWnbnaX
	 dhIRvbb0NvT6hng972sQfKAdW47GiC4+kxwBBCIW9QD5f3K0M6K3K6QVj9YG4YHgKuBP+
	 Q7sALkOqzSmnZQHE/avIn+9S2wbKHxMWZgk50nRW3AayQ4LE7QBWuhisSw0jQVAJkxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798729239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=66IgI4iryud/3pnVmVe7jzKCqIrEbAKT1PoUx4MVspQ=;
	b=a1uQ2lQPtQiCBNoWbENPS356BfL/ZIFnyBaopMJk+8D7RqxPQsvwk6gI+OO+FwNfsFUv
	 FzbGjuaB4r2Now+6tRpOmjq0evDgsQtQlbTpF/mvpGDr11KGADnMUUt4iJxCt3PU5n9X8
	 k3fGwlehNa4oQV15jSkfYUF+qQbm1kGLQwzoC9PyAkzA/SIRpOe1EytpxsYjuetQfRR7l
	 9r3Uv+hhr4NwzPN3VhJSGIrDQ8dJb9DSrBJcvoB89gADhhSDIgrf7OXEl65iY4ZmLBA5u
	 eycKqfAwHmoRdy3aob1JQre9VgxCU2WykzuIirc+eek78SwrzAIvV3zshLfsuPBiuZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798729239;
	bh=66IgI4iryud/3pnVmVe7jzKCqIrEbAKT1PoUx4MVspQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YXRuC6FtRCEmukyf1g4CNyyB3HWX0AIrEp57SUgH+5rSzOqQ1NG1lmVIrDrrFrvMr
	 HTFcgfRupXoiO7lJNEvRFRq5eAf3uKScI87Z4J5gfx1+AE/Po5fp9DvbTOcvoxWer+
	 7Dt3dkCd4eywh0CX9ugm324lNv589U64wMmnLU0nfl2UOkZ98et1To6Vw54lx9UjPM
	 hgKn28/WNrQFjCcQSrW/6mZTSvOn/gEqjhrntQ2JECD3FVpepQF2oKTnASjYr2xKfS
	 FQt/qNNELvowz7uwvqzuoxikqzxBuzvrGE+kgP4btq+pU58G1ApmHmjdyh69Z54dne
	 1FEcLYW5tdV4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A558D4062C;
	Thu, 31 Dec 2026 15:00:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BB81F448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B92FC4062C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8njlCKAJtES for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:00:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7372840552
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7372840552
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 701B94E4038A
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2A45C60343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:00:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 83DDF1155006D; Thu, 31 Dec 2026 16:00:29 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 16:00:23 +0100
Message-ID: <20261231150025.383082-3-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
References: <20261231150025.383082-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 3/3] package/odb: fix build with host GCC 16
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

host-odb 2.4.0 still fails to build with GCC 16 after the GCC 15 fix:

- GCC 16 plugin headers use C++14 features (auto return type without
  trailing return type), so build host-odb with -std=c++14 when the
  host GCC is 16 or newer, keeping -std=c++11 for older GCC versions.

- Backport the upstream adjustments for the GCC 16 plugin API changes
  (commit 9a82046a).

- GCC 16 diagnostics/context.h declares a global xml namespace, which
  conflicts with cutl::xml used by ODB 2.4.0 through "using namespace
  cutl". Add a namespace alias in semantics::relational and qualify the
  xml:: uses in generator.cxx. Upstream replaced cutl::xml with
  libstudxml in 2.5.0, so this workaround is specific to 2.4.0.

Fixes: https://autobuild.buildroot.org/results/a0b120eec1d704b66a3f8aa2c02e819bbad92989/
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...stments-for-GCC-16-plugin-API-change.patch | 34 +++++++++
 ...-ambiguity-with-GCC-16-xml-namespace.patch | 74 +++++++++++++++++++
 package/odb/odb.mk                            |  6 ++
 3 files changed, 114 insertions(+)
 create mode 100644 package/odb/0017-Preliminary-adjustments-for-GCC-16-plugin-API-change.patch
 create mode 100644 package/odb/0018-Avoid-ambiguity-with-GCC-16-xml-namespace.patch

diff --git a/package/odb/0017-Preliminary-adjustments-for-GCC-16-plugin-API-change.patch b/package/odb/0017-Preliminary-adjustments-for-GCC-16-plugin-API-change.patch
new file mode 100644
index 0000000000..080c66cb2a
--- /dev/null
+++ b/package/odb/0017-Preliminary-adjustments-for-GCC-16-plugin-API-change.patch
@@ -0,0 +1,34 @@
+From e0e0f973d0cdd985557a30db8d36ae973d7a8805 Mon Sep 17 00:00:00 2001
+From: Boris Kolpackov <boris@codesynthesis.com>
+Date: Tue, 10 Feb 2026 09:25:03 +0200
+Subject: [PATCH] Preliminary adjustments for GCC 16 plugin API changes
+
+Based on the GCC 2026-02-03 snapshot as packaged by Debian.
+
+Upstream: https://git.codesynthesis.com/cgit/odb/odb/commit/?id=9a82046aeef6b9b4deee08ee7b7ee5214b9556de
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ odb/plugin.cxx | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/odb/plugin.cxx b/odb/plugin.cxx
+index 892f27cb..378d15e7 100644
+--- a/odb/plugin.cxx
++++ b/odb/plugin.cxx
+@@ -149,8 +149,13 @@ start_unit_callback (void*, void*)
+   //
+   cpp_buffer* b (cpp_get_buffer (parse_in));
+   _cpp_file* f (cpp_get_file (b));
++#if BUILDING_GCC_MAJOR >= 16
++  cpp_dir* d (_cpp_get_file_dir (f));
++  char const* p (_cpp_get_file_path (f));
++#else
+   cpp_dir* d (cpp_get_dir (f));
+   char const* p (cpp_get_path (f));
++#endif
+ 
+   cpp_file_prefix* fp (reinterpret_cast<cpp_file_prefix*> (f));
+ 
+-- 
+2.98.0
+
diff --git a/package/odb/0018-Avoid-ambiguity-with-GCC-16-xml-namespace.patch b/package/odb/0018-Avoid-ambiguity-with-GCC-16-xml-namespace.patch
new file mode 100644
index 0000000000..b64178c3f0
--- /dev/null
+++ b/package/odb/0018-Avoid-ambiguity-with-GCC-16-xml-namespace.patch
@@ -0,0 +1,74 @@
+From 2a3e9cac963892212cbb88c5291834f286f693f3 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Thu, 31 Dec 2026 15:16:16 +0100
+Subject: [PATCH] Avoid ambiguity with GCC 16 xml namespace
+
+GCC 16 diagnostics/context.h declares a global xml namespace, which
+conflicts with cutl::xml imported via "using namespace cutl" when
+xml:: is used unqualified.
+
+Add a namespace alias in semantics::relational and fully qualify the
+uses in generator.cxx.
+
+Upstream: N/A (upstream 2.5.0 and later switched to libstudxml)
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ odb/generator.cxx                     | 8 ++++----
+ odb/semantics/relational/elements.hxx | 1 +
+ 2 files changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/odb/generator.cxx b/odb/generator.cxx
+index 266b75fa..2d101059 100644
+--- a/odb/generator.cxx
++++ b/odb/generator.cxx
+@@ -251,7 +251,7 @@ generate (options const& ops,
+           istringstream is (old_changelog_xml);
+           is.exceptions (ios_base::badbit | ios_base::failbit);
+ 
+-          xml::parser p (is, in_log_path.string ());
++          cutl::xml::parser p (is, in_log_path.string ());
+           old_changelog.reset (new (shared) sema_rel::changelog (p));
+ 
+           if (old_changelog->database () != db.string ())
+@@ -276,7 +276,7 @@ generate (options const& ops,
+           cerr << in_log_path << ": read failure" << endl;
+           throw generator_failed ();
+         }
+-        catch (const xml::parsing& e)
++        catch (const cutl::xml::parsing& e)
+         {
+           cerr << e.what () << endl;
+           throw generator_failed ();
+@@ -957,7 +957,7 @@ generate (options const& ops,
+       {
+         ostringstream os;
+         os.exceptions (ifstream::badbit | ifstream::failbit);
+-        xml::serializer s (os, out_log_path.string ());
++        cutl::xml::serializer s (os, out_log_path.string ());
+         changelog->serialize (s);
+         string const& changelog_xml (os.str ());
+ 
+@@ -978,7 +978,7 @@ generate (options const& ops,
+         cerr << out_log_path << ": write failure" << endl;
+         throw generator_failed ();
+       }
+-      catch (const xml::serialization& e)
++      catch (const cutl::xml::serialization& e)
+       {
+         cerr << e.what () << endl;
+         throw generator_failed ();
+diff --git a/odb/semantics/relational/elements.hxx b/odb/semantics/relational/elements.hxx
+index b13b3720..8e99a9e2 100644
+--- a/odb/semantics/relational/elements.hxx
++++ b/odb/semantics/relational/elements.hxx
+@@ -25,6 +25,7 @@ namespace semantics
+   namespace relational
+   {
+     using namespace cutl;
++    namespace xml = cutl::xml;
+ 
+     using std::string;
+ 
+-- 
+2.98.0
+
diff --git a/package/odb/odb.mk b/package/odb/odb.mk
index a234069952..08718bf497 100644
--- a/package/odb/odb.mk
+++ b/package/odb/odb.mk
@@ -17,7 +17,13 @@ HOST_ODB_DEPENDENCIES = host-libcutl host-libodb
 ifeq ($(BR2_PACKAGE_LIBODB_BOOST),y)
 HOST_ODB_DEPENDENCIES += host-libodb-boost
 endif
+# GCC 16 plugin headers require C++14, while older GCC versions are
+# fine with C++11.
+ifeq ($(BR2_HOST_GCC_AT_LEAST_16),y)
+HOST_ODB_CONF_ENV = CXXFLAGS="$(HOST_CXXFLAGS) -std=c++14"
+else
 HOST_ODB_CONF_ENV = CXXFLAGS="$(HOST_CXXFLAGS) -std=c++11"
+endif
 
 # Prevent odb from trying to install the gcc plugin into the hosts
 # gcc plugin directory. Instead, this will install the gcc plugin
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
