Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8368A606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KUipngJu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=enPBJRTd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DC5140525;
	Sun, 27 Dec 2026 14:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eQCI9AYPuafY; Sun, 27 Dec 2026 14:15:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5C5414054A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380937;
	b=Uj0JfMzuLLKEadURbrKyzOuaEv2PZcR7FcS1teNFL09s1hfvjrJljF5hd+7xDsW7gKg8
	 5EeelG7lFMZyNZ7Ll/i4ImK3A0XqYYLx8V6g8bG5+oHt2hD7S6HgacoLUNQnk8iH6hC5v
	 a1KReQtR8uc2ptYQZIM8LZ6NAKM87UllzH7TtcrTnlhTbFv3eLcX4YgJT/1JzITsnO07d
	 O0ETdG8v49bI+J+GIRgeS5ur4lKhlJH+HpM/BH+ZKXTfXdaKBjG1zsXoH/sjH7vPrUgQ3
	 YZXk77JaEU0gWVBPR5i2kQSWP4i0FLwxZg/rHcMa6Ca3dDLQrrJV+s1FBPe2IEvNn3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380937;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:In-Reply-To:References:From:Date:To:Cc:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=fShbLOqQYWzjrlOB7vDyb5VkUhLmb9OBIX2W5lWBdes=;
	b=S9BZmZRU75R7heNi3GAo8NWGvllbljs/7ShjU1JB5L4rgIIFIksdx6NoMVkRmrpTO0cG
	 cfDQHKFOt9CMNRku8cJ/gU7I699eetGFLKR3lDrW5fcckwa0GG2gw48+7LPmdqqZ4bCsI
	 qzOLuXB5dptybFdNwEujnNOirRtNbvX2cqESoYgG9zJNo/M+lR/VREgy3xei4zkeQtvfB
	 +9LS4iXg2djSqP59mcEhUUQdWrVq/1wuXl6Ztyz8SeIl7xXIb9NCWp7sLz1mDlc0AzG2T
	 ZJt4pRjqpkrUNpIgIWZxXKMWMiuS0HmTc6x0RpMf00QFF+2ghWXAUFs/h8BVPB6W8UA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380937;
	bh=fShbLOqQYWzjrlOB7vDyb5VkUhLmb9OBIX2W5lWBdes=;
	h=In-Reply-To:References:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KUipngJu5RXifFByha4x0UrpNFBaTOm3lpLZw+Z0bya4iS6ibNIXE3+EmrlC1i0ly
	 ypdwZIZ1LdaogUkaDZHnhg9C8MqkCwdtUvT32ZW4S2+H6NO/2GAw9N+x0sUAuFjFIw
	 E82reJzYkxYHQItxZcu4sehFuFVbLiYGFaGxp0e9SmX8Re7Y/CzmN+6NOn1CVgMu1l
	 kf7Oa664KcB2B1u5OhDGeTkyscdCjFSiSHfRclSpaRM7XsyfxKvaLsnIOYS6PueKEE
	 qoYiqAlEWR82eAs8q07HbwJRab8IJE7WH3ov6M9sTfqzQQZKg8brlMuztROiKEX1b9
	 CFHDVw2LvyqcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C5414054A;
	Sun, 27 Dec 2026 14:15:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 628E52A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 54E83605D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nahc_cEpkSUi for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:15:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D188605AF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=enPBJRTd
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D188605AF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:15:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hp21xBsjYLOpzhp22x0GeL; Sun, 27 Dec 2026 15:15:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798380930; bh=emMtBnikrDtxBmRIB9OXyJtsTBk2HgyDXtZK+9z+1Uo=;
 h=From:Date:Subject:To;
 b=enPBJRTdZ4yLb7S6mG27LKgRaOT3IJ6rtnFb15lyBqV4B/3qos7pqu0mwPrCfXAC2
 MOErEOiBmw8kSAOOlHlxZKKx4D0sOLcBAA0tVhxWKSWxAT/wwBfqa1UtVrDdA9Mj/7
 YtPEYgRkpQbSaVlXgsmQI+jmV3wp0a4bQxoLzjV9VmJSJkqnzghRQ8DKgE3J3NoD/p
 7kKoWnThhqEiwHO0TFYhLKpLuz8t0QBBCo9jcXGqBF5bueHPwB3ZJYQOEFZ3phEv7a
 xlZ7CGZOA5L+5lWhzi/GJj5oAiF6AX+WnhYbNN/4LFsXOxssyy69j6ensCf6VqdGvt
 JFCTn3LJiMhCg==
Message-ID: <92eaf5a4db1cf03bf5f54e6e27c00285edd87a7b.1798380928.git.giulio.benetti@benettiengineering.com>
In-Reply-To: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
References: <79e975bd834c31053b062de2efecd0457de577ee.1798380928.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 27 Dec 2026 15:15:30 +0100
To: buildroot@buildroot.org
Cc: Jesse Taube <Mr.Bossman075@gmail.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-CMAE-Envelope: MS4xfC8Kk39pGnChSnf4zxpECCWLLRMMmnpfia3+/JEApZwRtuAxCB5JEdITijpOe+JQkZ+v9e5p2IcJ4la+1c26xpYHhjUA3C3Rg7qsBuz/yJgxwGHEPEIX
 NWt+62x2S9NTWJ1CIAake87rXVZjeSAoZ6BGI8/QECRzZQ1QSn3OfeR/jv57tPT1IEZhJM2wpFcotbfVrtpGsrqgrx/XPC9NO1tCNIytJTaBhn0o2Ovv4Tki
 3aA8nfSmvd1Py3sAm2KGZfw6osVo2ojxgn4tNlr3biTGEFwLgWA26oTVRT5t47Qlh04Av7tlms72QZoIxrtsw5XhPcB1XWHOgumY4C0YFOCC9D53oU2NsGYI
 IRdH9XtdmnAA8TSmu6lhtAF1968HK/pfDK97HemiOY+O4OENvAzbWD+9KEPcfTME3ELlIZOC
Subject: [Buildroot] [PATCH 3/3] configs/orangepi_zero3: U-Boot needs
 util-linux
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U-Boot 2024.10 builds mkeficapsule for this board, that needs libuuid:

  tools/mkeficapsule.c:19:10: fatal error: uuid/uuid.h: No such file or directory

A full build works only because host-e2fsprogs already pulls in
host-util-linux, while "make uboot" fails.

Fixes: 1ae73f3dfa1d ("configs/orangepi_zero3: update BSP versions")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 configs/orangepi_zero3_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/orangepi_zero3_defconfig b/configs/orangepi_zero3_defconfig
index 3cc3e38d15..d257b8a30c 100644
--- a/configs/orangepi_zero3_defconfig
+++ b/configs/orangepi_zero3_defconfig
@@ -34,6 +34,7 @@ BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_zero3"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
 BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
+BR2_TARGET_UBOOT_NEEDS_UTIL_LINUX=y
 BR2_TARGET_UBOOT_NEEDS_ATF_BL31=y
 BR2_TARGET_UBOOT_USE_BINMAN=y
 BR2_TARGET_UBOOT_BINMAN_NEEDS_HOST_PYTHON_PKG_RESOURCES=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
