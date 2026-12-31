Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EC0606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FgKQCtgX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dAmc6X2U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61FBE4062D;
	Thu, 31 Dec 2026 16:25:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3RuLgSUyvn7o; Thu, 31 Dec 2026 16:25:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E75C140623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798734354;
	b=qIwHs2YVHDCI1kRfDYVL3CMroqM6858YbqtwGfWjaC4JgZiNAUr8/jRQqvFrq0JRJazY
	 k3Fqgb+wSECLhTQ/7PB8l2jRyw6h1V6Clhp7c9v3Ejib2H0d5+AhHdn4h3fxp/p6IwPhF
	 E2PMIE3gGEiAE+DeFL5vZJd2CkkE6JhyYivwhG02mhWz/K1rh6dQ0wROn53Oa1TAlPDuU
	 IgA4FfbLJad0iB9B8oDFh/jTJ9Q/xYaoeK7j+BjzNw7KDmxFufXGR/yqqAAsHcYvkootL
	 2AymfaTDQs5r1UA9xb437o/9tMQfWM10DU94GY/7YB2In/EovI2Eu8MH+8wxv1X8Z0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798734354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bjjHiezop2j+jYyQN/aCDlYi3yeZqc3e/q0ZjEusevQ=;
	b=e9RhuqX74Kx/ZElI59Y06Js1ISOFvRitRDmZz7uF5up/LfvxIp816VVPUZ7/Kuk6caTo
	 VaqxcFay1PcEMXpG5j/wgfTSWipAQIEggyo7OpwUr9e1SJoTLVtz7givpkOkIDMfz4SA/
	 AHua+XpXnu+T/qc6X6gOFdp/NvAn3PklIFb6jkqEv+supBcLV+l7fbzInlUftOYeLyKLk
	 TK3pRTZZt9t7b/zZmupgqBa/X7IMjTJ9879tddAFCsxsBHh+2JUwfFcOo8W/FFzXI++6i
	 57P7Q71sK2lMJW7UywCTlZCvC6izg1OVQwy0/vrKmzD/IHvlOIRZh4NIvZXb9m5GGxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798734354;
	bh=bjjHiezop2j+jYyQN/aCDlYi3yeZqc3e/q0ZjEusevQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=FgKQCtgXyAdidTWtGyyhc62EtWFyx0+gOpO+L+k6oBdeKjc1IEWYoJ2ztEQ2ovhPA
	 XnykJ+3n7EO+r3SkO7cn/IwfUOP75ltiIW6ZTkznWqDNEwofg9PHplvIvxvp9Undzo
	 iOoHX+GGqs0S9vfub2H2hY66DN11LwNH/xNwld1q3C0ZrIU5Do01kqbwfGmYglc9Pc
	 fpytTmvG8wpd56Hzknfl5jncXiJwjotEzHVXmugCWiGMLehRDGm0v6Ooe7g5CoV/HZ
	 KM5WaRGbqigKXv75vHgUF1NdMcTqjxV8knL7mdaEA7ipD/YeIbGfXzDDtEbHLwNDP5
	 cqbw/R0kfvaIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E75C140623;
	Thu, 31 Dec 2026 16:25:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E52012F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D75B74019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZ4JEpqBcZDG for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:25:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 12EC740074
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.177
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.177;
 helo=smtpcmd15177.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dAmc6X2U
Received: from smtpcmd15177.aruba.it (smtpcmd15177.aruba.it [62.149.156.177])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 12EC740074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:25:48 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jIyIx8o9B75O9jIyIxbzzW; Thu, 31 Dec 2026 17:25:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798734346; bh=SIcZGwaMHA93nuRkblgyCwWiSSH5+DVx42X8g2ctsbo=;
 h=From:To:Subject:Date:MIME-Version;
 b=dAmc6X2UZTD+Rmby3fsuocvFluftiYKHx6IL+r5o3O1Vip47vwVvIpiDT3ZH+PVuL
 JtxR/UyrnNKhdCmR6ioxoOFhZr8jqULFccmIoOHt5tXWU+ONB5SFTS78S8yPFJiUww
 l220u/jogTpW+xViIqWD4bF01IM2ezFoocELwZUZyNoFoSD6TFwFeNM3E0soXhoeK2
 NOONPflN0/gO+NT8/HNHLZRoobVFoU57L2kR6qzzT9X3CFC9/xCKRK7KyghzuEkMIS
 n8+JsbTLNrcHNrJK0qW33adR57xKSWqxHCYRdMUpPwFAA/XOcNO4SIQDZXTp7+RuWj
 7UpNI8So8aQKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Fiona Klute <fiona.klute@gmx.de>
Date: Thu, 31 Dec 2026 17:25:46 +0100
Message-ID: <20261231162546.1086786-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAb8rw98S2+aRP1BzLrfcOWrqzRQkAECdH1iki6ef3ETqkKDZq5YbT2gJrbjXdcaDPJF825IYjn5/wCFg0cRWeGq9rEccfIgpWmGJyDXFVKbOS3R5DAC
 YAgLQFELofPruZcHlbTVl/G92AqZqrAmRG15RyG57NaTqmbSBQ+IOfzRBjVA5u0b6LRjDWfBdHJ4t3xBH4Pclgn0hveSAR28WKUoHaiL5wpYLQ7iSAfkvzGz
 BMKL0hDvaZM3mi26zB9HXw==
Subject: [Buildroot] [PATCH] package/busybox: fix module loading when a
 device disappears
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

At boot S10mdev passes all the modalias files found in /sys to sort. If
a device goes away between find and sort, sort can't open its file and
exits without any output. modprobe then gets no alias and no module is
loaded, so for example the network doesn't come up:

  sort: /sys/devices/platform/soc/[...]/input/input0/modalias: No such file or directory

This was seen with a USB touchscreen: its input device is registered by
hid-generic and then replaced by the one of hid-multitouch.

Read the files with cat, which skips a missing file and goes on with
the others, and sort its output.

Fixes: 07f46c2b6dae ("package/busybox: support automatic module loading with mdev")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/busybox/S10mdev | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/busybox/S10mdev b/package/busybox/S10mdev
index 3c6f47c18c..5cfb1e2c69 100644
--- a/package/busybox/S10mdev
+++ b/package/busybox/S10mdev
@@ -12,9 +12,10 @@ start() {
 	start-stop-daemon -S -b -m -p $PIDFILE -x /sbin/mdev -- -df
 	[ $? -eq 0 ] && echo "OK" || echo "ERROR"
 
-	# coldplug modules
+	# coldplug modules, devices can disappear while they are listed
 	find /sys/ -name modalias -print0 | \
-		xargs -0 sort -u | \
+		xargs -0 cat 2>/dev/null | \
+		sort -u | \
 		tr '\n' '\0' | \
 		xargs -0 modprobe -abq
 }

base-commit: f1e8320ebea6722e3353d545b50c8122996bfdb7
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
