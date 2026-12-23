Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05366606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OAoJWdxb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PvuaczAW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D30D280E0F;
	Wed, 23 Dec 2026 20:34:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PMeb1m6oGi9N; Wed, 23 Dec 2026 20:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DA9B080E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058090;
	b=LHJkQSqmho+TxlRtO3JWX81SZ5SPf98jthsd46iM+Cy+L2Zz0ID3lCtYE7GeMfzK39ac
	 7Wrn2Cc37O+BRT1vH+ScEeg5IA6S2v1wDtkoQapnW1EPb9Ne3Zqp/lZqfroJcEk341/WQ
	 MN+dCT69AmnuvWIWB5coUsX4SpZRuPIN7Dc5bzEXC9Nh8jhjk631XjaoD8dZafsk4Y3u9
	 0HV6v10PlwL2iGTLFVyyfbZuq9uhhDLfltOgraGqQyUDI22szIqMzavvlpuZHulIE0hP2
	 uDJrG8sxgB66CH/Q66Sdxj3pVJZCqPdx591g0n2FCo8AX6V9XzAAoE/4jhq6QZZjlKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058090;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=n0JXIJqudZBUJG9Cii38tB16HhjMNwbI9Vb09i+fK4I=;
	b=fuj6GynGK5zwQJAZA1PXH1WSaHtj7uVz3TVwV0VIZzxwjGBYt0vJpFicf6Bv1rF6pcr4
	 BlpQSMB+igoTIZ7rltAPJj5wlZh1mF8K9nCfYcKDdamj7KODXfd4lt5mFlDnIhsVUx3CF
	 a2zV0fdCcnx4kH/T8TbEiOTf243AUwgtbrKhcxURbLm//nmTjVn2Bd2iQ8O/p1Wm11V3S
	 aik/mgn82hNIlUgJGFmJONxz0QGx+RgqXzGRPCGf1sf+gTSzsJNxUfy9ZGVXKRsMQGcjd
	 Yypi5Aoau5Hf/kJu0mtfXLsZw2KkQ2ptNdsEcXUwZPTq59nnf0v4qPYdRdnp9/3dVxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058089;
	bh=n0JXIJqudZBUJG9Cii38tB16HhjMNwbI9Vb09i+fK4I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OAoJWdxb+iaivYDaRh8RNbhhl6LA9xX+qzXaOGbShRzLBFyARPeOPgl4196tP9Qfd
	 irRtlfB3/TwYUQ8gixg3IRdCovSRBGWRVAH72beIStbGeSnGnKB6dM3w2BEF2sle8u
	 CsKW726IOXsWcc+vobu12T09cQGJ7/S0DtnG+WVecKS9Uzr2st5c7HOszGyew2VaBz
	 oWl0kN9wwMZUQyK9pnPnjVLyJzGbCVgzE8AjJxDUrN4ah5WmhksKSzJ+6wFQQ3DA8Z
	 108e5sLwR4eGkgnJvBLDJYmwro578RJ33unWtBiq2+djkmmaStia+lW4ayPpFQxnL/
	 8EsQY9uq2HRcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DA9B080E86;
	Wed, 23 Dec 2026 20:34:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EA50345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F58C60884
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ilgylqwpwtBe for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C58076073D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PvuaczAW
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C58076073D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT2oxpLaGkTaPgT2pxQe3Y; Wed, 23 Dec 2026 21:34:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058083; bh=OuLcbHo5ZZdAEhty+utPO4SJ50m4bwceZBnNt23J4Ig=;
 h=From:To:Subject:Date:MIME-Version;
 b=PvuaczAWtwHo3lXqcwvu93vXFlmZPuvfPDsHkH35ebTDvkpLkrGMU24Rs8mm3PPOs
 ea8UYTjaTh+Ge5xTKgzbPTEYav9YeXzSmQTUR+z+lE3U5ZSmCoUiRu3cFcJWcHbECQ
 Bf6aCPoCSNam8WMT7xGi9ong7RPQrzG/6s4qUCPErsuCspf7wgmec0pUsv5zdiWoLd
 8EgtUPP+pNfIkDmlE+0AgGz7D4MoI54SEemalBk++XzbkS1MfRt9Nky4D40qBjHt0P
 MNWCpvBXQ5o9DWQCoMKrHJ4ZW8+YVPpTICC11Se0V1K/1nd8lMWBNs3Nwg8fc9+h8u
 1dvFKQ1ikFNQg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
 =?UTF-8?q?C=C3=A9dric=20Ch=C3=A9pied?= <cedric.chepied@gmail.com>
Date: Wed, 23 Dec 2026 21:34:39 +0100
Message-ID: <4c7e11a365684432fbfd9b49f8004d23fad0c6c0.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHt2r9cDkvLaBu1yI6s5smIQeu8jXgbwRTTPXXLbvJ6ddaFq/X8XQl7oQolFmTuogp72NHJVHRGA5mp2mUUHIQj71N8OgrD27aJKQqe1dEjmM+oVl/Wa
 iQHztTQ/f7iNX8mZnvMa9K1cV/KbrM3uTZz8hMX2m1rkN1vX6RSRPUD1HFlwbP5YpF3UuMTppnP0derjEHOMKWV3bOhR9fXsNE3w70DcbwvIvtW3UJsppedd
 Qdy0kNN5bcQWH7OHlCo9VxDDorlRtzmxHayUqARxOThAutB4Co5oHNmAnV1yVMse
Subject: [Buildroot] [PATCH 04/10] package/znc: fix build with LibreSSL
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

The OpenSSL 4 backport made common_name_asn1 const. With LibreSSL,
ZNC maps ASN1_STRING_get0_data to ASN1_STRING_data, which requires
a non-const argument.

Preserve the type returned by X509_NAME_ENTRY_get_data instead of
adding a const qualifier unconditionally.

Fixes:
https://autobuild.buildroot.org/results/9c1b95fe6a89dafa547673f56af06c2c42f34c7e

Fixes: 0adedbe86909 ("package/znc: Fix build with OpenSSL 4.0.0")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...eserve-constness-of-common-name-data.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/znc/0002-preserve-constness-of-common-name-data.patch

diff --git a/package/znc/0002-preserve-constness-of-common-name-data.patch b/package/znc/0002-preserve-constness-of-common-name-data.patch
new file mode 100644
index 0000000000..1c5b562763
--- /dev/null
+++ b/package/znc/0002-preserve-constness-of-common-name-data.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:17:25 +0100
+Subject: [PATCH] SSLVerifyHost: preserve the type of the common name data
+
+With LibreSSL the compatibility macro for ASN1_STRING_get0_data
+calls ASN1_STRING_data, which expects a mutable ASN1_STRING.
+Let the compiler infer the pointer type from X509_NAME_ENTRY_get_data
+so it is const on OpenSSL 4 and mutable on LibreSSL.
+
+Upstream: N/A, fixed differently in https://github.com/znc/znc/commit/5bd5ecc5b8212f71dbda6934f6baf3510d96768b
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/SSLVerifyHost.cpp | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/src/SSLVerifyHost.cpp b/src/SSLVerifyHost.cpp
+index f110baa..c6c8ecf 100644
+--- a/src/SSLVerifyHost.cpp
++++ b/src/SSLVerifyHost.cpp
+@@ -307,7 +307,6 @@ static HostnameValidationResult matches_common_name(const char* hostname,
+                                                     const X509* server_cert) {
+     int common_name_loc = -1;
+     const X509_NAME_ENTRY* common_name_entry = nullptr;
+-    const ASN1_STRING* common_name_asn1 = nullptr;
+     CONST_ASN1_STRING_DATA char* common_name_str = nullptr;
+ 
+     // Find the position of the CN field in the Subject field of the certificate
+@@ -325,7 +324,7 @@ static HostnameValidationResult matches_common_name(const char* hostname,
+     }
+ 
+     // Convert the CN field to a C string
+-    common_name_asn1 = X509_NAME_ENTRY_get_data(common_name_entry);
++    auto* common_name_asn1 = X509_NAME_ENTRY_get_data(common_name_entry);
+     if (common_name_asn1 == nullptr) {
+         return Error;
+     }
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
