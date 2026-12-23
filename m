Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8A5606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=seyfXqpd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=blUuPGrF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D72D60AB0;
	Wed, 23 Dec 2026 20:35:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h0BC07wvmdLf; Wed, 23 Dec 2026 20:35:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 435A460AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058103;
	b=oVTcSFnUutdXYicGVCdhc81SHt68l1ZK+U0tO1JDh7iUn2DHcjtSwiWMdkofgXspRn5d
	 pCYSXbYUa6lBMcCA3GSp73GSN8hdLEBDbKx/yA8Uv0XzTyWEWFPnJu0C+IeGJfAzOm0U3
	 OdIwdStdiAyFZeiWrYO2zexMtVlwEP1IMJWM0594jvB55VIWArzVjHYNoLGJw93MQw0gZ
	 ecDb1sazGy1r8/WKBohg8FssqBpJMylpd1ewV+Zh+zEmiKPlnMu2xtmff1fZvV6awXr+j
	 KiCypxV4TLtNd6glaAQdNIufaCquJSA4Z8bVbEdm3mN4MZqOFxPTzBNLE1sTKy8lCzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=qPA7eVXjiN58CGCN/MFEVdBuxuwCNe7N9hEzcPzUnL0=;
	b=hQcKHrXl28xbD0EDYC3ethUvyQfCIsBE9hKpdjramPGtp6ubJTVc1HV37sUp/ITac8Nq
	 RyPDOZKne2CA3D6ps2IetdywmFxWUuQdMbC0sqerOy/hb67ArZ+hR6EST4uhLqjz7PZJF
	 igwJjQxEjEt6kPupH7X2FjR+HDYrG5WWPaG6frkrNLergBynhIx9XE6tTqjqRx4rOyWGN
	 UmPn/E7UigXX+YcDKs7DtUKgv9F+AH8LHD+LrEFdInLVx6Jr+ydudMfvAhVGjABHQOt3E
	 d75LaOF8WVoA/544pAOp8sfB8yZJrBMjGr+GRxLXxhd9SSRJy7TQHT1B1+j3hpJbXTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058103;
	bh=qPA7eVXjiN58CGCN/MFEVdBuxuwCNe7N9hEzcPzUnL0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=seyfXqpdwT7tuBfeerbaFKj1VdwgoKGAhm4M009bd/YEZwsSFRsaAE7mku+0X+spB
	 zGlQkaB8RLkxt4WD7r+wyLlpYhPhO+7+Q8cFDFVeZsRQCGjjnBrdJ7GmgHhHGzaWmx
	 Q8y5T+vuwNvhkVX85oLD1DNvRn2MDyAs1kqxvfM7lY7he27jTZUMYOqp8O1Rb0ER64
	 9q5fPmFLghwY/9WYiVY4EoP3zmkcYLsVpACLpXU0GfkuIii0n3JX4/+RmhgkBbbVAW
	 ypErQadMlD8tOTRiYK11pxVfiYwT6g1v3nzP3a02Gh3qXdniKXPYSP1Dm/YyIlIGRZ
	 4B9uOGy+1vCuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 435A460AD6;
	Wed, 23 Dec 2026 20:35:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B6F253F9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B028540149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEw8fgvhGl4e for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A7D74402F5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=blUuPGrF
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A7D74402F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT32xpLe6kTaPgT33xQe4z; Wed, 23 Dec 2026 21:34:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058097; bh=Fx50vDBdjRXr1OOf8/5FaDZnscjBii9XjxEFkmjkRAU=;
 h=From:To:Subject:Date:MIME-Version;
 b=blUuPGrFc9IWzyjJfdTIM0NC+riy5yFlM2DA/cd3OBV6xnURVpCcCTUJFpozvs8Yh
 PmL1mVklX3oDP8tQkW4vnCCqQiGFJWQ+mf+OBzQiIzCUZuuPGitPHYyqL96/qI/K4e
 Pqg1FL/gd3ui9D0wIyQ0/CdEFM/2LMwdvhgCL6c3tqV6d1VfQ9fg3QOkAzhmDPmOB8
 JyiEZwD2bzgW4oC7f81S6LO9pYygIltxkyt9H2/PJiBACGPxDWLM+BLvYLGJlZL3uZ
 DTTNNE2SywdcW7LevKzKbfCNRdzCQ820iYTGqKZODnFWYYOzz9Cz6wt/Id9erhZ9Ou
 kTmKlV23poM3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:34:52 +0100
Message-ID: <6d24faaf66402ba9963ba190eede455f72697091.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNgC4nLmwVy3MD/ymaohU8Qly9E8h93pr4wpUI0AH5DyW/RL4EkUUtMe5JJM5TDxP5iAG/CgPUsQOilF45KDOiAmXTF+WoNOKqVZn9yWldY/A5SqSD/2
 znjwAqnBbi5h3TeuaCVUxxQsTHZBW0p0oaL2YMzQkF6gO6ZPRjSfm1LA3wsMH4Mh8EUInDN0mC9gJCpl3PFUu7k1PY5JG0ZUZJ1X4Qc3ojbex9CuAj7UPOE4
Subject: [Buildroot] [PATCH 08/10] package/libks: require libopenssl for TLS
 support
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TLS code added between 2.0.5 and 2.0.11 calls SSL_has_pending(),
which LibreSSL does not provide. Require libopenssl and simplify the
selection of its engine support.

Fixes:
https://autobuild.buildroot.org/results/50cf4df5e2022b58c165d60aae66bc3d88682ca7

Fixes: 69dbd64802e5 ("package/libks: bump version to 2.0.11")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/libks/Config.in | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/libks/Config.in b/package/libks/Config.in
index 17a008d7a0..f62638c48f 100644
--- a/package/libks/Config.in
+++ b/package/libks/Config.in
@@ -4,7 +4,8 @@ config BR2_PACKAGE_LIBKS
 	depends on !BR2_STATIC_LIBS # dlfcn.h
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # pthread_setname_np()
 	select BR2_PACKAGE_OPENSSL
-	select BR2_PACKAGE_LIBOPENSSL_ENGINES if BR2_PACKAGE_LIBOPENSSL
+	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL # SSL_has_pending()
+	select BR2_PACKAGE_LIBOPENSSL_ENGINES
 	select BR2_PACKAGE_UTIL_LINUX
 	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
 	help
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
