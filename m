Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6E0606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cmLGt8CZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18E8480807;
	Fri,  1 Jan 2027 17:51:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uybk4HNMxwXx; Fri,  1 Jan 2027 17:51:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0A6C180C0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798825860;
	b=AO6m10Pcvv4r8Grn2JDdTs5PrvNQc6Qtm9DoU/nWSNRvLJ6y5uw1eqS6PT1wXtMLuQTA
	 jjf06gIVWF/fpQLFpEgC5ArJVrLE0HzeWc0Fw2Csv60XraaQleaSXY4nakFIbXMbGxTO0
	 nnGSUYG1ywjaYy77Tzj6jUJnP3CrEGBl5iKdoKjiBpTIrmvsoY6vsBiyv4Xhfg/FPZCVS
	 h8JjncL+UpCj1nuf36BxBnCF5O6+P72bEe9LYz5nfccyMKYutoaNCzqc7oJ7wW/lF1aK5
	 p9FB3CPoGvUWqGTCpKSCIL3dpIaeRmHqywdVhOQRH5/YMFqhMSciMoyDyBE3Y2vdFow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798825860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=7K795hU3QL+8/l8C9EkxzgTdK3kmf1S6/Q9E0sqtVfs=;
	b=EUn4qisGFm0j+5SSUAgfMaqQWdCbIdKuwyMrFg+Wmv/LlNbz2Vsaec6MAruK3fjmyXbD
	 yNZV+kmf9Zrnpf5lcZyO5ydj3D9iP4kqViOMF6FWnELSIWFq2qMRNBTF4Zmsm+0JFRLa8
	 BNug/DeMxxiCBaNnplSpwSokqp8yB4qaOiqI53bpnrlWitFtLYy7OGx08DN/nGzEbVXpp
	 VLI12TMCSFDnBozZlq4o+WJq/zj25qz5+0Vns+AvC0tqFVqh8cDX3NxMVhMD3btJ72pG9
	 F+imoJyOyheIsBWFcmmrgS98RTnO7OczqZqYDCXFgZSgbHbj33IsMVsjg5omsc8xYhA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798825860;
	bh=7K795hU3QL+8/l8C9EkxzgTdK3kmf1S6/Q9E0sqtVfs=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=cmLGt8CZDKXEU+vfzN7BihNg3K+5aTrI4RBRTDUgEO8JJRwF02pYuou/8kl+EOIPP
	 5rD5OLrGsKgl/NJso564yqtf0TykK9qQmlybpY6kqBu246B+C102eNbW/S0TDGDadK
	 wPGsReiwUqF9Gml9hW7AyU8EWtacR5+3oDNx6g/UD00ZCSAMIbvAzie96AC/J3Bxdd
	 JMxGlr+sFt49xAv1hxTgcsUeM8llP2trsi4LBpzPh28qnafFvt1iIbfoDp+Dj+091X
	 gaQ/dOCNirCNPYIGJo2/WCNK0ELgRRGPt618R1BPFx6gi2HUZE/txwSrCuYWQGPEpa
	 u3sCKaIujBdqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A6C180C0B;
	Fri,  1 Jan 2027 17:51:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DD830106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:50:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE9CB80C0B
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:50:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rEMzNNjRTvSI for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:50:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1753C80807
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1753C80807
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:50:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id F2B954E4051C;
 Fri,  1 Jan 2027 17:50:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B570F608D0;
 Fri,  1 Jan 2027 17:50:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6E76711550051; Fri, 01 Jan 2027 18:50:50 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Pascal Huerst <pascal.huerst@gmail.com>
Date: Fri,  1 Jan 2027 18:50:45 +0100
Message-ID: <20270101175046.1362865-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/google-breakpad: fix build with host
 gcc 16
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

google-breakpad fails to build with host gcc 16.x when linking
microdump_stackwalk and minidump_stackwalk:

  source_line_resolver_base.cc:(.text+0x3798): undefined reference to
  `vtable for google_breakpad::FastSourceLineResolver::Module'

module_factory.h defines FastModuleFactory inline, which constructs a
FastSourceLineResolver::Module. With gcc 16 at -O2, speculative
devirtualization of module_factory_->CreateModule() in
source_line_resolver_base.cc emits FastModuleFactory::CreateModule() in
source_line_resolver_base.o, which references the
FastSourceLineResolver::Module vtable only emitted in
fast_source_line_resolver.cc. The stackwalk tools link
source_line_resolver_base.o but not fast_source_line_resolver.o.

Add the upstream fix, which moves FastModuleFactory to
fast_source_line_resolver.cc where the vtable is defined. The patch has
been submitted upstream:

  https://chromium-review.googlesource.com/c/breakpad/breakpad/+/9062787

Fixes: https://autobuild.buildroot.org/results/c4b67511e753ae75f7bf1615d850dfaf8da44704/
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...essor-Fix-stackwalk-link-with-GCC-16.patch | 92 +++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 package/google-breakpad/0002-processor-Fix-stackwalk-link-with-GCC-16.patch

diff --git a/package/google-breakpad/0002-processor-Fix-stackwalk-link-with-GCC-16.patch b/package/google-breakpad/0002-processor-Fix-stackwalk-link-with-GCC-16.patch
new file mode 100644
index 0000000000..776e6cdcd3
--- /dev/null
+++ b/package/google-breakpad/0002-processor-Fix-stackwalk-link-with-GCC-16.patch
@@ -0,0 +1,92 @@
+From 1f5bb0062cee466009965b71c6d88fed5444d0ae Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 01 Jan 2027 18:26:53 +0100
+Subject: [PATCH] processor: Fix stackwalk link with GCC 16
+
+module_factory.h defines FastModuleFactory inline, which constructs a
+FastSourceLineResolver::Module. source_line_resolver_base.cc includes
+module_factory.h for ModuleFactory and, with GCC 16 at -O2, speculative
+devirtualization of module_factory_->CreateModule() emits both
+BasicModuleFactory::CreateModule() and FastModuleFactory::CreateModule()
+in source_line_resolver_base.o. The latter references the
+FastSourceLineResolver::Module vtable, which is only emitted by
+fast_source_line_resolver.cc. Tools such as microdump_stackwalk and
+minidump_stackwalk link source_line_resolver_base.o but not
+fast_source_line_resolver.o, so they fail to link:
+
+  undefined reference to `vtable for
+  google_breakpad::FastSourceLineResolver::Module'
+
+Move FastModuleFactory to fast_source_line_resolver.cc, where the
+vtable is defined. source_line_resolver_base.cc now only sees
+ModuleFactory and BasicModuleFactory, so basic resolver users no longer
+pull in the fast resolver implementation.
+
+Test: With GCC 16.2.1, ./configure --disable-zstd && make
+  src/processor/microdump_stackwalk src/processor/minidump_stackwalk
+  succeeds; it failed before this change with the undefined vtable
+  reference.
+Bug: 602175315
+Change-Id: Iad56ab9cac19e0b6bb8318ebfa9bd89c297dac10
+Upstream: https://chromium-review.googlesource.com/c/breakpad/breakpad/+/9062787
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+
+diff --git a/src/processor/fast_source_line_resolver.cc b/src/processor/fast_source_line_resolver.cc
+index 4506cd7..fcfcd44 100644
+--- a/src/processor/fast_source_line_resolver.cc
++++ b/src/processor/fast_source_line_resolver.cc
+@@ -60,6 +60,15 @@
+ 
+ namespace google_breakpad {
+ 
++class FastModuleFactory : public ModuleFactory {
++ public:
++  virtual ~FastModuleFactory() { }
++  virtual FastSourceLineResolver::Module* CreateModule(
++      const std::string& name) const {
++    return new FastSourceLineResolver::Module(name);
++  }
++};
++
+ FastSourceLineResolver::FastSourceLineResolver()
+   : SourceLineResolverBase(new FastModuleFactory) { }
+ 
+diff --git a/src/processor/module_factory.h b/src/processor/module_factory.h
+index 215b8d4..1dd8f93 100644
+--- a/src/processor/module_factory.h
++++ b/src/processor/module_factory.h
+@@ -27,8 +27,7 @@
+ // OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ //
+ // module_factory.h: ModuleFactory a factory that provides
+-// an interface for creating a Module and deferring instantiation to subclasses
+-// BasicModuleFactory and FastModuleFactory.
++// an interface for creating a Module and deferring instantiation to subclasses.
+ 
+ // Author: Siyang Xie (lambxsy@google.com)
+ 
+@@ -36,7 +35,6 @@
+ #define PROCESSOR_MODULE_FACTORY_H__
+ 
+ #include "processor/basic_source_line_resolver_types.h"
+-#include "processor/fast_source_line_resolver_types.h"
+ #include "processor/source_line_resolver_base_types.h"
+ 
+ namespace google_breakpad {
+@@ -57,15 +55,6 @@ class BasicModuleFactory : public ModuleFactory {
+   }
+ };
+ 
+-class FastModuleFactory : public ModuleFactory {
+- public:
+-  virtual ~FastModuleFactory() { }
+-  virtual FastSourceLineResolver::Module* CreateModule(
+-      const string& name) const {
+-    return new FastSourceLineResolver::Module(name);
+-  }
+-};
+-
+ }  // namespace google_breakpad
+ 
+ #endif  // PROCESSOR_MODULE_FACTORY_H__
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
