Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CF6606A32E
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LPm2RVRN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E110160B44;
	Thu, 10 Dec 2026 19:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iTR0FUcfHfTM; Thu, 10 Dec 2026 19:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3170960B5E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932484;
	b=CeESCZ40G+lWWQ3kTTibfhbLpHgsHNoIGHnPHCK8LbI7q7zJiRGDioWc2tw+oTf0lFAL
	 4xbFZ6O3hij/yn+50+6priVmHCpvm2McCVqtzMAMhUJJWiQ9enDjBsJIzBaLRH6z/h8b8
	 1srPyb2kUpNcqQp2b0+QRRo+f5+sfv0k1VmpBx8ANBNJQfkDEI/NohzmkKERYtsnh2k5b
	 t7/yRdv2QQkqXXnLo3UxlyViByr6HmtKCB1buEGK9tmAa6khOLf+zYtQPeTkkDp6gUEoq
	 ulhqAFdrzHfY3Acr2L4w7KmkiDPlX1hmsys8sL9SI57XzX/4iwiyc6trmwaaYJVd1+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932484;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NBq/zTQ0XZ/+Qmq93tmvI0hLyIAeHIOMiJAGBwEIEgM=;
	b=DvdMGyUrsQw0gKoStd+/8PBB/h88nc/6ltok8nC5O0RSsjlrTwTVTUmhoEe/KGPslPNX
	 MM4k0+zbUsdqR5aahET6WjLrguSkPy3EI99YV0wxM7Fvty64z5raPlxkvQWLHyouKRJne
	 +t8IJ39vtDgmzeay3LqIiI9gR/CLjqXdop7/YrNadbBEUR7Ipz0OxhXZy3j8MJ2lV6wOz
	 69TULaYJS91tGIjxPDCw9McwxhrOyHRXusGZFBguXLyUXu+sldZqbq08p+FrkOEU22FMj
	 As/rNZYHcqanp/MctawSZcVOeo6t99l0VwzxeVcfz/WjHEV/a0tPvtTYcjDT0WugEgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932484;
	bh=NBq/zTQ0XZ/+Qmq93tmvI0hLyIAeHIOMiJAGBwEIEgM=;
	h=Date:References:In-Reply-To:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=LPm2RVRNeUI3UzGRi5DcBbvj1qeDcCPGZoj29wAC1dZDvehOr7eFI+mN4viXAZD/Q
	 OtNvaNIsQfwr2gZE8kP+5QdJYUC6zTn+d8rFXIxkr/7cgotZkOnkNtQqhSLoS+t3vJ
	 a44r6mhLtl7eYP27U6a9XMbjguPLa04kCGRirgpSMsU3kZdMvLdMy6Yj5jAB2VTKdN
	 nnX9LgkRqGMyfVDkxecAQPHCBkrhmCfevqiGPoD2EXA14LuqFop5tpnTlWR/2D5Y3M
	 qa5GAHIbND5GesRpoHELirhGIoWKgjUZkjwBqnvS+40ahiflQs/YQ+6UIvvwKG5Dec
	 LWwJ4VPtTJFgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3170960B5E;
	Thu, 10 Dec 2026 19:54:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BBC3A36A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AD31A40AFE
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lW6IpiP4G91F for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 466FD40AE5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 466FD40AE5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DB7C24E41961;
 Thu, 10 Dec 2026 19:54:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AA52060861;
 Thu, 10 Dec 2026 19:54:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 36B6011ED1375; Thu, 10 Dec 2026 20:54:33 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-ti-sgx-updates-bbb-v1-1-9fa12ce11d8d@bootlin.com>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/5] package/ti-sgx-um: remove stale target hook
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI_SGX_UM_INSTALL_CONF was removed by commit c38b5566fe34
("package/ti-sgx-{km, um, demos}: bump to latest TI version") but is still
mentioned in the target hooks.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 package/ti-sgx-um/ti-sgx-um.mk | 2 --
 1 file changed, 2 deletions(-)

diff --git a/package/ti-sgx-um/ti-sgx-um.mk b/package/ti-sgx-um/ti-sgx-um.mk
index aeee90686bb6..b21eb54587e8 100644
--- a/package/ti-sgx-um/ti-sgx-um.mk
+++ b/package/ti-sgx-um/ti-sgx-um.mk
@@ -27,8 +27,6 @@ define TI_SGX_UM_INSTALL_TARGET_CMDS
 		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) install
 endef
 
-TI_SGX_UM_POST_INSTALL_TARGET_HOOKS += TI_SGX_UM_INSTALL_CONF
-
 define TI_SGX_UM_INSTALL_INIT_SYSV
 	$(INSTALL) -D -m 0755 package/ti-sgx-um/S80ti-sgx \
 		$(TARGET_DIR)/etc/init.d/S80ti-sgx

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
