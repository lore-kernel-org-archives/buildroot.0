Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23DE606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 17:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WaRi3axA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 923AA80CAB;
	Mon, 30 Nov 2026 17:14:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DtDAoTpU3Vi4; Mon, 30 Nov 2026 17:14:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 972B480C45
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796058875;
	b=SgTi8cvai63PFyBb4Nz6+qEk7x2CU4nayE36q6jCNECz4EUWSxx9Wb1WLOJjFxo6esJt
	 6cucgQ2nczlgmIS0e2WlcjC/cdHVlONjiCoLR2cvAo0cgVshDIDqb/y6xhsuxEUMR0rJS
	 DKwcBw2xvdYXMC5VRUfbSo0KBYKFVvH33Buy0SKuRPKEeZ3J8A2Hc3gDpuenUWPDjOA/P
	 3lrtIz36VKHe9xYBJ9+6jGFobS2MSuImIB4Iguo18FdscJYzwqPgt4GCvMbYiZ6NwppO9
	 r3XycOVFfz8LZiTKGFJe/h4C7b5THZWsP9NnH7P3lH602rJ/aVsDsFgxr5C0exohn3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796058875;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=tS8nPQiOAgn2BIroQlTlIeO/uUxCZKi4fVBQrpqsqGU=;
	b=kxda7OzkY2Ghoarw4BV5CZ07GC5G7uWwvkQz9aNIssFox+X1bpET4f8ojns2FER5j2lr
	 2lV7G5DuPqK9H4QdGsdnhGaGr8/xYlqYk6FgdpqzgG8bS16UKfwO2EGJvN5juPzUadSl5
	 TW0b7hizT/VMEAPvg+iZfuN3D6g6MjiBe49raCZoBVswSHtv9d2pqfr7RtnvyROgbKkvU
	 4aZ1Zcf5pcgeybVa/VJCmnMqlK+XR2mcuZmNmE8Rzhvpk+pIhb+zCUQuYmQK9hTZ6YAwq
	 sUy2ucSJYzDJ+z2lo+0WsgYfcc5Os7OvwxWXRJ/VIRolSoXDB/RR7UWBY5FHlGk6NbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796058875;
	bh=tS8nPQiOAgn2BIroQlTlIeO/uUxCZKi4fVBQrpqsqGU=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WaRi3axAlSR2LyL1Q0TQd8QDzW3EI7aVAUxcQS6sHFcEbjNPelrQ7ODYsrb0zeh7L
	 gTo1UBZJu6vc9NANSpf5jQequVws1YqOSnFz5wRbQH17SbvL88fRJXrtbLe1UAI9Ay
	 4E9GXUn0R9KV0LtfPQVEeKznIWIXiwGsgncvCYMPs/t16UMB5IV3ohECL/5gdVVNk7
	 Px0MJUXs9LXDsxSaQkvfuOAxEfxl176NTuzBMFhAwKL9Q1jQOlXHc1uTWQYpneqwTf
	 jqshzzLmT9f7u1DsQHeOgRCwvxiPHi5+J5WWjEn0esnK4G5iLmygcvfj7M3meWbhW3
	 78Sc+NpjsfbKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 972B480C45;
	Mon, 30 Nov 2026 17:14:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B11E0D1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8CE704066E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XNLScb1x93iT for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 17:14:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5730840621
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5730840621
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:14:29 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796058867; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:SoT3+zibcGDmJJ8qiVfXRR4PDTYW
 8wZv3avK0eAL0JkhQ3eY74tMZWSEHQfocdiXgMMBk3LPT8Wi5wfCI3r/0vIDdjGriw0lUoM6suZ
 Ts8dMAhPh732Hd/dx/70oKHFCYWT0K/2PAv6sEEXDHw9kJKk0F47nuwLuTH9TwEjP9ZbJdRfwSD
 SniVaNyuYI8ovd+UZiKvrxRQP7joj4NEWt2KzqiYd+LCsA4VAcdZmD7ysoi6Gv3dPAZc4OreIFv
 wY7lLytjxx+FmMEdIK56XSUHpPwXH+CEEbvmyJPHps2lzvFgtE7WYGufya3eC6iur3cNa9EnOkq
 B+vBc67aGGmZbg==;
Message-Instance: m=1; h=sha256: Ka+HcxnaE/pbHUJHKtV69nba5HkAe3hiinH2yd/EKc8=:
 kOaRvTpXZziIj7wDreh3skWR/Pubr7x03SorvtSP+Q0=, sha512:
 bF+xrgbfTxfdgyb7r0IQT7BWhl3V7ViKTwJJ6m7dXAIfUQdOs4pJ/1xxLDa0XCz0pp2P+OwNmZ27Iv04O/zt8g==:
 ciN8muRtDRcmNFTvacGMzhgtnIuJ8Joumu/+5MElUnVWlzkohaGkGvEzWhg1D0MO64S1iwZAFGl+ARltF1TdwA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MtOKi-1yM2br3cgY-015hs0; Mon, 30
 Nov 2026 18:14:21 +0100
To: buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>,
 Marcus Hoffmann <buildroot@bubu1.eu>,
 "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
Date: Mon, 30 Nov 2026 18:14:07 +0100
Message-ID: <20261130171408.3637890-2-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130171408.3637890-1-fiona.klute@gmx.de>
References: <20261130171408.3637890-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:jOAmn72zCtTfa07INnCle3KVvs5F5Qwwoq/0Sl/SvAN/9znVkZo
 Ub4bOpmXmOwZHrg2bN9bI9dAIDPnP8pSqSIb4r7fTiU6da9v4foBl4EJNtjacklR7KLpNEz
 1U1cWsGuqBNzd7gYupus0x5vzkYpzHv0ppFdWL5GOBAbA5zJbIhdBwgFwpUkRzrFazmbDu4
 KmkMtoB1OAXLhH8YzOwRw==
UI-OutboundReport: notjunk:1;M01:P0:E3hc8X3hQFc=;seVcncsAbmOxRKh0ih6FLblPpff
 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
 TTx3+7KcOsBc8invC/yzuqSJRa8HQKOE7
Subject: [Buildroot] [PATCH v2 2/3] fs/cpio: configure Busybox applets if
 using Dracut
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>

Dracut versions before v113 tried to call "busybox --list" to detect
the links to install, which fails with a cross-compiled Busybox
(unless Qemu user emulation or similar is set up with binfmt). Since
v113 the list can be provided in the DRACUT_MODULE_BUSYBOX_LINKS
environment variable instead [1].

[1] https://github.com/dracut-ng/dracut/commit/ead7b349c37d4943cfa16e5e119e362a2af71940

Signed-off-by: Fiona Klute (othermo GmbH) <fiona.klute@gmx.de>
---
No change in v2.

v1: https://patchwork.buildroot.org/project/buildroot/patch/20261126192435.1826415-6-fiona.klute@gmx.de/

 fs/cpio/cpio.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/cpio/cpio.mk b/fs/cpio/cpio.mk
index a87d4d7f9e..ce39e47d93 100644
--- a/fs/cpio/cpio.mk
+++ b/fs/cpio/cpio.mk
@@ -85,6 +85,7 @@ define ROOTFS_CPIO_CMD
 	)
 	export DRACUT_ARCH="$(ARCH)"
 	export DRACUT_INSTALL_PATH=$(BR2_SYSTEM_DEFAULT_PATH)
+	$(if $(BR2_PACKAGE_BUSYBOX),export DRACUT_MODULE_BUSYBOX_LINKS="$$(cat $(BUSYBOX_DIR)/busybox.links)")
 	$(if $(BR2_PACKAGE_NETWORK_MANAGER),export NM_VERSION="$(NETWORK_MANAGER_VERSION)")
 	$(HOST_DIR)/bin/dracut \
 		$(ROOTFS_CPIO_OPTS) \
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
