Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B189606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YNWqC4Nr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fE6BGIQV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2EFFD608B9;
	Wed, 23 Dec 2026 20:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 95U8kTmk06oX; Wed, 23 Dec 2026 20:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2286A608E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058095;
	b=ZpEQeq9ph3AvKLtQDWRScN5GgxJj9PuN90imyyELGI4J+q8CW5wZ3SMKXlkP1zrBLUca
	 oJ2tbVOSGUZXdhKEVvzhOZR3xWZgd6lZ8vPl7TiMUD/eVPG7XbrsW407zH4u7ugA5+EUD
	 CA7sx7dbBWOz5YsrYHcML6w8s9lK+wKlvzz6yX8ZeFxAsw0ytlm5+OMllOu5rJrEZS4FM
	 /NJ8dCE5W1D7yUzqg7QboBciMc8Ts3T+680BWJQ0DiAkSuqx9EUmvTsjKnmj7Y4El88f3
	 PJCYhDeE/nB+6M4Yw9P5+SigiqsflXwgNgu/lOmTXwsSJM9sl2upsH6IUZSEtVaIZog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058095;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YORltbHnd/dF2RIN5OVfAFu95jnYEFyUIyq/gOhRq+Y=;
	b=NqvyAKzAVIILQ2IUQh3ovOEYRfvEOzB8++zXv1K7uLdZ40EOa2aBIBeX3t+MLfMHO7Ex
	 ws8+lATwQrYIRMbz1P9SGkoEU097sO7Z5jdc1M5Wh8JNoqo0fB9H7jogeGzYixv5bMefO
	 p5L0kwcehCaYQ4wbFbc59EcVnHMVlQyNkqE1H1Hy76ylrXhp/+zjeoNkmbnxRAOdhhrMm
	 zU9kCPvxTnkIistIh0eNvkKgxP4z/eyy+v+Z0zKoLQLmk3cikXY5VL73FqdB2mP5IVAEW
	 EFa3lY6Od69f3MpRt4NRBr0s+f2aX/ZNHsIm6Fg2ef2c9RNbfNlDuLES1QbEL7l+wmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058095;
	bh=YORltbHnd/dF2RIN5OVfAFu95jnYEFyUIyq/gOhRq+Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YNWqC4NrrGmXtV1tP3iafCRX+YCOTXtPXrA4Llzy45a5WdrwIuAUcnVxHEpnzztmB
	 41c9AWSHN/43mlTKspLBU4z16wiaX+f7q8BuOcPNPkGIkuLFQ5g11hayU1q95E3CMY
	 kVJL8bi+DFAsg8VpuCI+GhuIpHyMKThDVll2UCPycK46mUrcPSF628ReRsoOWcLhv/
	 OpKlNWGnp99qc1cNpd3B2m7Z/ZZbG5JRkXv1K/I65iYnu7j4g80jNklC13tCEdVNS/
	 UrYu6sMcpd4RSt6+xxvTCArfFaP0xflEa1Vg6K3I1L+oCRoSHSnTvnoYY+kuPnrHMn
	 hLV1xKDpmelYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2286A608E0;
	Wed, 23 Dec 2026 20:34:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BB80345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4142D40B44
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMJgj-EGDYyX for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C5A1C40AB5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=fE6BGIQV
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C5A1C40AB5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT2oxpLaGkTaPgT2pxQe3R; Wed, 23 Dec 2026 21:34:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058083; bh=xc+0ZnqRkNAGJkn56cCqjiHkDyvLvb+anhzaEvCUQqY=;
 h=From:To:Subject:Date:MIME-Version;
 b=fE6BGIQVgc/j09tq/1+dBAVxlbNajCWwS2/OOhbxvKtl2384Xk8bHoPWxJuZczawc
 KSXcqSPIa4Cyzq/guVNV+6JlakQyJ2R+1IJ2W4K4gRUM6SNwHG6/CVssJqe47zEOqD
 89o4vVwIPcEY9AE0TRaEBA5iBloZDKR7wBifBtjjaiCK9NAs79l6t9pqMH4tYxw4dF
 NijDsp2Gqydo+Gz26GNiLYQ7EJysOhvzB9M7brriUUKKONh7y8u1wviygBRDaShkXz
 ySSj2dyLWnf+sSALlj/iMzjz9I4RtZN+f9cU5kQkp9XK2sm5vJ2MN/KEr0xHqf+IgM
 IRDE0ISf4uG7g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed, 23 Dec 2026 21:34:38 +0100
Message-ID: <97b07f4a68c37e8b2a97b8a18f8455678d7fa44f.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHt2r9cDkvLaBu1yI6s5smIQeu8jXgbwRTTPXXLbvJ6ddaFq/X8XQl7oQolFmTuogp72NHJVHRGA5mp2mUUHIQj71N8OgrD27aJKQqe1dEjmM+oVl/Wa
 iQHztTQ/f7iNX8mZnvMa9K1cV/KbrM3uTZx3dbjpZSQPKCXljUa/CGa/EKCgrgpdlVfZYC9/98aRz4NyJdNbOxcBFcGp4YIddUUswybd6uFcmveGIkrzx2fI
 yX+x6g9oZ4ISA/rmdnM8kkOrkKHaJDIBu8TUXrTOG+Y=
Subject: [Buildroot] [PATCH 03/10] package/lftp: fix build with LibreSSL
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OpenSSL 4 backport made the subject and issuer pointers const.
LibreSSL still requires mutable names in X509_STORE_CTX_get_by_subject.

Pass the names directly from the X509 accessors to keep the types
provided by the selected TLS library.

Fixes:
https://autobuild.buildroot.org/results/a5624ed0afa0dc99f297220da4d2fb5b3967eafb

Fixes: a16d792813d4 ("package/lftp: add support for OpenSSL 4.0.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...icate-names-directly-for-CRL-lookups.patch | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 package/lftp/0003-use-certificate-names-directly-for-CRL-lookups.patch

diff --git a/package/lftp/0003-use-certificate-names-directly-for-CRL-lookups.patch b/package/lftp/0003-use-certificate-names-directly-for-CRL-lookups.patch
new file mode 100644
index 0000000000..e1e0d297ce
--- /dev/null
+++ b/package/lftp/0003-use-certificate-names-directly-for-CRL-lookups.patch
@@ -0,0 +1,69 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:17:25 +0100
+Subject: [PATCH] lftp_ssl: use certificate names directly for CRL lookups
+
+LibreSSL expects a non-const X509_NAME in X509_STORE_CTX_get_by_subject,
+while OpenSSL 4 returns const names. Pass the accessors' results directly
+so the types match the library in use without casting away const.
+
+Upstream: https://github.com/lavv17/lftp/pull/790
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/lftp_ssl.cc | 12 +++++-------
+ 1 file changed, 5 insertions(+), 7 deletions(-)
+
+diff --git a/src/lftp_ssl.cc b/src/lftp_ssl.cc
+index 962143c..906eba4 100644
+--- a/src/lftp_ssl.cc
++++ b/src/lftp_ssl.cc
+@@ -988,8 +988,6 @@ const char *lftp_ssl_openssl::strerror()
+ int lftp_ssl_openssl::verify_crl(X509_STORE_CTX *ctx)
+ {
+     X509_OBJECT *obj=0;
+-    const X509_NAME *subject=0;
+-    const X509_NAME *issuer=0;
+     X509 *xs=0;
+     X509_CRL *crl=0;
+     X509_REVOKED *revoked=0;
+@@ -1009,8 +1007,6 @@ int lftp_ssl_openssl::verify_crl(X509_STORE_CTX *ctx)
+      * Determine certificate ingredients in advance
+      */
+     xs      = X509_STORE_CTX_get_current_cert(ctx);
+-    subject = X509_get_subject_name(xs);
+-    issuer  = X509_get_issuer_name(xs);
+ 
+     /*
+      * OpenSSL provides the general mechanism to deal with CRLs but does not
+@@ -1050,7 +1046,8 @@ int lftp_ssl_openssl::verify_crl(X509_STORE_CTX *ctx)
+     obj = X509_OBJECT_new();
+     store_ctx = X509_STORE_CTX_new();
+     X509_STORE_CTX_init(store_ctx, instance->crl_store, NULL, NULL);
+-    rc = X509_STORE_CTX_get_by_subject(store_ctx, X509_LU_CRL, subject, obj);
++    rc = X509_STORE_CTX_get_by_subject(store_ctx, X509_LU_CRL,
++                                       X509_get_subject_name(xs), obj);
+     X509_STORE_CTX_free(store_ctx); store_ctx=0;
+     crl = X509_OBJECT_get0_X509_CRL(obj);
+     if (rc > 0 && crl != NULL) {
+@@ -1090,7 +1087,8 @@ int lftp_ssl_openssl::verify_crl(X509_STORE_CTX *ctx)
+     obj = X509_OBJECT_new();
+     store_ctx = X509_STORE_CTX_new();
+     X509_STORE_CTX_init(store_ctx, instance->crl_store, NULL, NULL);
+-    rc = X509_STORE_CTX_get_by_subject(store_ctx, X509_LU_CRL, issuer, obj);
++    rc = X509_STORE_CTX_get_by_subject(store_ctx, X509_LU_CRL,
++                                       X509_get_issuer_name(xs), obj);
+     X509_STORE_CTX_free(store_ctx); store_ctx=0;
+     crl = X509_OBJECT_get0_X509_CRL(obj);
+     if (rc > 0 && crl != NULL) {
+@@ -1103,7 +1101,7 @@ int lftp_ssl_openssl::verify_crl(X509_STORE_CTX *ctx)
+ 	    const ASN1_INTEGER *revoked_serial = X509_REVOKED_get0_serialNumber(revoked);
+             if (ASN1_INTEGER_cmp(revoked_serial, X509_get_serialNumber(xs)) == 0) {
+                 serial = ASN1_INTEGER_get(revoked_serial);
+-                cp = X509_NAME_oneline(issuer, NULL, 0);
++                cp = X509_NAME_oneline(X509_get_issuer_name(xs), NULL, 0);
+                 Log::global->Format(0,
+ 		    "Certificate with serial %ld (0x%lX) revoked per CRL from issuer %s\n",
+                         serial, serial, cp ? cp : "(ERROR)");
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
