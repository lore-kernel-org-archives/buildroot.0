Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B68606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lOubk9Bx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E11DC6064F;
	Thu, 31 Dec 2026 13:01:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ec2H3qhILadl; Thu, 31 Dec 2026 13:01:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 09D0B6071F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798722092;
	b=ZIQ0IXDnkvu0aeJec4f7A56/e9h8s396OJr0MkraA5TOSnRKYNrtwTuOkG1UrVolV7rn
	 wqPlJIANOnjOFvgGcXEbZCqoR0ejLn43gBVPAYLagEDYzIFUbpMFW2aGRQ6qryh/7pYH+
	 Pk29unJtAd7P7fHcIbvAEmz5KlzCzybKqzC+IHQIyX6d0dixiH14CxVjG6ZMUDEE4uqqP
	 N/P2iV4oZGhyec5P141y29IpBQiyZEWjXZi5G1KxSqg272XJDMNO7JOem+OlBQa2mBpSL
	 v/noF8soP3JxzRRvL14monP5r1d+eSH13l299PnBv91dZIcl3CFuyVrmTjPJsLiL+Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yiGkeCfIYcgTTz4svSjCgBQxN3rbx/uEsIuLI/AhmjA=;
	b=bPfrBLa21TY1koaQYO0TLg3y9c0X1BcNK17gATFSH0a3X5KgiterbjfHEhIT3mpq7qc7
	 IRmRAW4oVQKvTecnP+UM6+EVWbvC01k6rOkHmp0cBBXT2PWgBBIYAk8PekCMmnAv4BzdW
	 GueOoXVsC4YAz1SkyZiwbzkfZWM4Hg1cHZOmPR/22RFZd5WCih/SJ6MMhwd3RDXfaC9C3
	 wDiG8BVQ/dgqoWQ8YNx7dS+CYxvcBLghn2U74hXzlFhmW8zsMA8enYIDoSz8ptDgLOKYR
	 W2b/6dr0osXeJdgezflN7+JO1aACRTgp1VtTAx3TZXWBolFz4TjJxykqH9OOE8BGlOw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798722092;
	bh=yiGkeCfIYcgTTz4svSjCgBQxN3rbx/uEsIuLI/AhmjA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lOubk9BxbxNa6ygsxZofNgpkt7z6eQwm927ZLYOUoFlxz9v4VABYj7u0cukpziswO
	 ge8Z78RL+uW/tSS4xc4y0Zy4S2fsKobyuV09CkSb1388MHGfPWBJtLRSHteynIWYGK
	 NiP3nUc3slv6IDzKKrMmEZ2xdOP0eUnM5f/MG6BaZeGYAstmwHdgtpuBQcFIky9JdE
	 SU3WVKloBut/kAzhGU4THYp28UrUCGmNvtJdS4DFZv9nPlyC3JE81HELgme1LIxX0/
	 h9uA+AS43FfZu1R94tc4wmSvJJMm6qfVoPfLKoooCVW9tFAk8lcWNHSbYUqT+dMT7y
	 MVnmskaYuoe0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09D0B6071F;
	Thu, 31 Dec 2026 13:01:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B015D106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A18E46071F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BtXp7zQihtUt for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:01:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CB2176064F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB2176064F
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D750A1A020B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AE34A60343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EDA1111550075; Thu, 31 Dec 2026 14:01:26 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 14:01:19 +0100
Message-ID: <20261231130121.49176-2-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231130121.49176-1-thomas.petazzoni@bootlin.com>
References: <20261231130121.49176-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/2] package/mender: fix Config.in comments
 after mender version bump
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Config.in comments of package/mender/Config.in were not properly
updated after the 5.2.0 version bump:

- The systemd dependency comment should only be shown when the
architecture dependencies are met

- The gcc bug 64735 is mentioned in the comment, but is incorrectly
treated as an architecture dependency

- The gcc >= 4.7 dependency was not handled

Fixes: 34c6f77f89aee44e4e324646c3700c79442e2f8c ("package/mender: bump to version 5.2.0")
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/mender/Config.in | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/package/mender/Config.in b/package/mender/Config.in
index 8f16e2312f..81ab05bc3c 100644
--- a/package/mender/Config.in
+++ b/package/mender/Config.in
@@ -48,11 +48,14 @@ config BR2_PACKAGE_MENDER
 	  https://github.com/mendersoftware/mender
 
 comment "mender needs systemd"
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
 	depends on !BR2_PACKAGE_SYSTEMD
 
-comment "mender needs a toolchain w/ C++, NPTL, wchar, not affected by GCC bug 64735"
+comment "mender needs a toolchain w/ C++, NPTL, wchar, gcc >= 4.7, not affected by GCC bug 64735"
 	depends on BR2_USE_MMU
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
-	depends on BR2_TOOLCHAIN_HAS_GCC_BUG_64735
 	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_USE_WCHAR || \
-		!BR2_TOOLCHAIN_HAS_THREADS_NPTL
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || \
+		BR2_TOOLCHAIN_HAS_GCC_BUG_64735
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
