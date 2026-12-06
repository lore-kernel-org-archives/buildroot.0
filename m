Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8B6606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GrrN9wNa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B6E680FBA;
	Sun,  6 Dec 2026 17:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RWEooQkaeJ1M; Sun,  6 Dec 2026 17:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ACE3780FD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796579978;
	b=FJjTkyauMW5LKmrr7vB42iFDpg8+sBV1ElUJ9KZhkcMe7Bqbbz8F8RcJrncw4+oUngoa
	 FXWCBcatqjy7nv0kEiIufFVHtgfyc3oKq1KjMZaQtdre6TqtLKXALVOrXqe3J0jfBSU38
	 pmXMqQjh58/TMeVnmzFm4uaHAKY3C3X+gZ2XJSN77XQFpX+7etXocKhj1m/53nvzXBPY2
	 BqitysIY4VCxjGVKxbKSA7nhRc/XK+MwdCTtlRCowafTjz5zNSXoEvi9UlDl21W2k1JtZ
	 Ybqc4xM4u3Q+GrU5Wb0oURozP1HZmz/dh0M5Sc1Ak8A5+WrL0rNy1Ur+FJ33/0CP87w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796579978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=scG6bK0ABlSAnKkmc7iwDTpxnOlKQStp+9ipiuUki4k=;
	b=VC30E83cFwcZs4a0GJWfi1MGKdi9iUXb1j3e8FM424Xc0sdjuKf7gCJrrtgavFyn0fQu
	 pIILdGgJkDDuCXfmxxrWP8X3WbASJKVLek/WqUpzX8g505m1OenmFXebsiWVGMIxrw0Nb
	 xTTYuXDdFb+PbboVvPjEz7wMEnLeWZP/X9pRr66qY6JX8ryfnao013/VFu/orq6nXxth6
	 zjk14iciFc48YcOQqvW498JgSKV9vh2Lgs/hdltx9nI/Wy0/dV3kmxqdReL9CVjhax1oz
	 LHZpd5faHCyi5iyD+ffyBAL6UtvPJMUmh3BV2hoX5lFRZ2e3gpb2T+cVWb3RKKup9fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796579978;
	bh=scG6bK0ABlSAnKkmc7iwDTpxnOlKQStp+9ipiuUki4k=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=GrrN9wNa9E1HEQmTwQcppVDbBJHn04sRLH0vXEtDDpF/JNplnnb1EIq1F9yDAsFDN
	 zpOPShI4nCgxebApc4WZ0xdt/h9Rqd6OFoGOY0Yca6gY6qmNalcKQbF+WRyOw+Z0tj
	 joHf4oa7sofwjeKJ8WRVx1VNYByZuvwiRUrQgsHVMgKMeiauOEuJKH900KGh0OewUY
	 Z0sJ/GIoyUQTtF6WD4j0KpzN9+VOCf9NKUVdqQ2decouET9rxeSEPApDCA8s2LQ/GT
	 RsSLbG7tjNFH64bsBbVfp44k4Asq0mDmoO19V4IfoHtZolpEo0raZ2C9796sy8iAch
	 axqUKMkydxaaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ACE3780FD8;
	Sun,  6 Dec 2026 17:59:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27C2B2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:59:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D2F940556
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:59:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id djPqSbOmag1b for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B00CE404DC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B00CE404DC
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:59:34 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id DF3282C85054;
 Sun, 06 Dec 2026 18:59:32 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:59:01 +0100
Message-ID: <20261206175902.235188-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/tpm2-{tss,
 tools}: fix Kconfig logic for OpenSSL and mbedtls
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When both openssl and mbedtls are enabled, tpm2-tss.mk prefers the
openssl backend, but Config.in forced
BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL only when mbedtls was disabled. If
another package enabled BR2_PACKAGE_OPENSSL with LibreSSL as provider,
tpm2-tss was built against LibreSSL and failed:

src/tss2-esys/esys_crypto_ossl.c:566:26: error: implicit declaration of function 'RAND_OpenSSL'

Instead we force BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL whenever
BR2_PACKAGE_OPENSSL is enabled, matching the backend selection in the
makefile.

We also flip the dependency on FAPI support from !mbedtls to openssl,
which now allows building fapi support when both mbedtls and openssl are
selected.  This was unavailable previously even though the build already
selected the openssl backend in that case.

And finally this makes the dependency on not mbedtls in
BR2_PACKAGE_TPM2_TOOLS_FAPI redundant because BR2_PACKAGE_TPM2_TOOLS
already selects BR2_PACKAGE_OPENSSL.

Fixes: 5394df640091 ("package/tpm2-tss: add Mbed-TLS crypto backend support")
Fixes: https://autobuild.buildroot.org/results/25c/25ccfe3c614851d4b11b7f0a4b6f8c4e87bc62a2/

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 package/tpm2-tools/Config.in | 5 -----
 package/tpm2-tss/Config.in   | 8 ++++----
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/package/tpm2-tools/Config.in b/package/tpm2-tools/Config.in
index abe6aa5689..0dcf176dfd 100644
--- a/package/tpm2-tools/Config.in
+++ b/package/tpm2-tools/Config.in
@@ -26,16 +26,11 @@ if BR2_PACKAGE_TPM2_TOOLS
 config BR2_PACKAGE_TPM2_TOOLS_FAPI
 	bool "fapi tools"
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4
-	depends on !BR2_PACKAGE_MBEDTLS # tss-fapi
 	select BR2_PACKAGE_TPM2_TSS_FAPI
 	help
 	  This option enables Feature API (FAPI) support in
 	  tpm2-tools. The FAPI tools are prefixed with tss2_.
 
-comment "fapi-tools not supported with Mbed TLS backend"
-	depends on BR2_TOOLCHAIN_HAS_SYNC_4
-	depends on BR2_PACKAGE_MBEDTLS
-
 endif
 
 comment "tpm2-tools needs a glibc or musl toolchain w/ dynamic library, wchar"
diff --git a/package/tpm2-tss/Config.in b/package/tpm2-tss/Config.in
index f4bd8c3cdb..66088acc33 100644
--- a/package/tpm2-tss/Config.in
+++ b/package/tpm2-tss/Config.in
@@ -2,7 +2,7 @@ config BR2_PACKAGE_TPM2_TSS
 	bool "tpm2-tss"
 	depends on !BR2_STATIC_LIBS # dlfcn.h
 	select BR2_PACKAGE_OPENSSL if !BR2_PACKAGE_MBEDTLS
-	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if !BR2_PACKAGE_MBEDTLS
+	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if BR2_PACKAGE_OPENSSL
 	help
 	  OSS implementation of the Trusted Computing Group's (TCG) TPM2
 	  Software Stack (TSS). This stack consists of the following
@@ -37,7 +37,7 @@ if BR2_PACKAGE_TPM2_TSS
 config BR2_PACKAGE_TPM2_TSS_FAPI
 	bool "FAPI support"
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # json-c
-	depends on !BR2_PACKAGE_MBEDTLS # configure: FAPI has to be compiled with OpenSSL
+	depends on BR2_PACKAGE_OPENSSL
 	select BR2_PACKAGE_JSON_C
 	select BR2_PACKAGE_LIBCURL
 	select BR2_PACKAGE_UTIL_LINUX
@@ -55,9 +55,9 @@ config BR2_PACKAGE_TPM2_TSS_FAPI
 	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_FAPI_v0.94_r04_pubrev.pdf
 	  https://trustedcomputinggroup.org/wp-content/uploads/TSS_JSON_Policy_v0.7_r04_pubrev.pdf
 
-comment "FAPI not supported with Mbed TLS backend"
+comment "FAPI support needs OpenSSL"
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4
-	depends on BR2_PACKAGE_MBEDTLS
+	depends on !BR2_PACKAGE_OPENSSL
 
 endif
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
