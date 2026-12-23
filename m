Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F65606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C1VmJ+bm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AfyQhXrT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69FFA40B8F;
	Wed, 23 Dec 2026 20:35:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fr_ivvqnf8mT; Wed, 23 Dec 2026 20:35:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7595340BAB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058104;
	b=UAVMj6ikgQZEHGedyXdht+gEHsw0RiMRRYFCfLgvKSikL7nU4fbepAOsCeOP8T6cRW6H
	 IOz8q3K476IlARfWK2usrdhTSUfAIkxYZYocjQE3cZ+pj6ek4Q/34eNU1v4bqwp/zlm0O
	 bNtvexUq5fb+ncmAyMq8gwgDRwBLfPWBg4gea+Mk0iN75ac0xfMVcfwSElwUUmIFwErhF
	 V7a3Fy7hRFcvHf818RAwpJMpIHntPKKyxYqwO/TT5yqdUpm+JSggdUGEaKtmlGWO+DTxD
	 vprv2DfVN1WHQfVN8liDYSq87szQvTyKB+OgXqUOBtiBqSrXRQvB7XM22mfebn1UTfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058104;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9TuCYHXOy6WN32cc3YkMVrm0+QUnXdxYjE9xaU5d9Fw=;
	b=rBZFH2ylVeES9g+8xeJzXH//Ski8r6FRuZLduOuReLvwBbusyK8RUOdnHMA3hrdXTo5y
	 3Hw31yGv/jB8986loXtb8j3WBL8jUIJGX/uWwk++ZvdAZGakW8AQkNQe7ba070FovWde8
	 GQYitNrZrPI+S5ga9/K+MQnA9k1FnwIQVl7Tx8dE5SBzvbQfAPz9AC0/yxyOJpgxi6rLf
	 0X+TX0yG493xSWLlNmz9TwsIiUDyszFtuEaI2FiW4KphSwahPfx/aUiqD8/PCEunMQjf4
	 Ms+SkNpMHjC7SBvKnhYtixK7xBiEHPmznGWY4hz3Vxnlf8WFFL6mjKSZSCN9tok/UZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058104;
	bh=9TuCYHXOy6WN32cc3YkMVrm0+QUnXdxYjE9xaU5d9Fw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C1VmJ+bmGaTHfG++Jg9sbHrFOVN3pff7t3RN+DNAcss8NUDLnBMCfTLask9uoy1Gp
	 +Eoac19WreNeLbQmT56Af6lv02bSIB/8KPWg5oDPWHhlv8/kDsqhr4Dn29VTYeHO3u
	 GCF/0bCGTt8AqSTU4/MSgDFAUik8vnqOVoUYr9nRMh5sg8IbBLTV1vJVbpG8oOfoEa
	 oos3JPuZpankMh+qaEy/hq6A7vwWsTFHkwgp4iSpTxjw0pIAE0U48dFnPui1hQ3OwQ
	 RcadahOrBmo1CPSxqF7xYFBSSyPvbAd+EwJiSw6MhewDszQIQ0Hzx3Ti8dLSfMB1jG
	 L6VntgrFkTc6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7595340BAB;
	Wed, 23 Dec 2026 20:35:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E1F9345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2486F810B7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jQdCoQIb_8Fu for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 131C080F76
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AfyQhXrT
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 131C080F76
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT32xpLe6kTaPgT33xQe50; Wed, 23 Dec 2026 21:34:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058097; bh=OYrviBIoDmubwe0Ux2SWbl7jXR9YRvyfWCRHQfO/PxM=;
 h=From:To:Subject:Date:MIME-Version;
 b=AfyQhXrTNKLIWT9gy0H61aZcpZLDw4a+kHu8FkvPZ7jTnxXxNoTcoOe88GBORuvUF
 AsGLVWKxeunSq1GYRqsSk13viHbftNx6f7A9kh2s96//cMbHhWzNog3zejczrYq+5u
 oV9WyThMXFyRGM0dN15rJx+a/vhnf2EJKawSZR8eM3rihuMR/51WsRl77S9d5IZpiN
 e2R3eSoy3Q97dAOR8KWrPIvUBXUgyFY7D+/GbV+ClRmX4V7fdhFL29o9bRYP2UADKX
 Ci04g5ZK69u5HfZlThS1LtKBYuhIrfyPV8LHgGk+WjPfwYLtcugiSBiVVXhWRzENXI
 NSd2aWhA8tbrg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:34:53 +0100
Message-ID: <33e9260818543ee5c66989598ef06487597f4d06.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNgC4nLmwVy3MD/ymaohU8Qly9E8h93pr4wpUI0AH5DyW/RL4EkUUtMe5JJM5TDxP5iAG/CgPUsQOilF45KDOiAmXTF+WoNOKqVZn9yWldY/A5SqSD/2
 znjwAqnBbi5h3TeuaCVUxxQsTHZBW0p0oaL2YMzQkF6gO6ZPRjSfm1LA3wsMH4Mh8EUInDN0mC9gJCpl3PFUu7k1PY5JG0ZUZJ1X4Qc3ojbex9CuAj7UPOE4
Subject: [Buildroot] [PATCH 09/10] package/ustream-ssl: require libopenssl
 for the OpenSSL backend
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OpenSSL backend calls SSL_get1_peer_certificate() and SSL_trace(),
neither of which is available with LibreSSL.

Require libopenssl and its tracing support when using this backend.
Leave the choice of OpenSSL provider unrestricted with mbedTLS.

Fixes:
https://autobuild.buildroot.org/results/87015edda689626a016a037cd16605bbed664f1c

Fixes: e1050a3a5088 ("package/ustream-ssl: bump version")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/ustream-ssl/Config.in | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/ustream-ssl/Config.in b/package/ustream-ssl/Config.in
index 6fc54f3bef..1e4fe558f7 100644
--- a/package/ustream-ssl/Config.in
+++ b/package/ustream-ssl/Config.in
@@ -4,7 +4,8 @@ config BR2_PACKAGE_USTREAM_SSL
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # libubox -> json-c
 	select BR2_PACKAGE_LIBUBOX
 	select BR2_PACKAGE_OPENSSL if !BR2_PACKAGE_MBEDTLS
-	select BR2_PACKAGE_LIBOPENSSL_ENABLE_SSL_TRACE if BR2_PACKAGE_LIBOPENSSL
+	select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if !BR2_PACKAGE_MBEDTLS
+	select BR2_PACKAGE_LIBOPENSSL_ENABLE_SSL_TRACE if !BR2_PACKAGE_MBEDTLS
 	help
 	  ustream SSL wrapper
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
