Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B84606A33F
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 08:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GgbA4NC3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.othermo.de header.i=@oss.othermo.de header.a=rsa-sha256 header.s=MBO0001 header.b=LbIZz9bv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C764186252;
	Thu,  3 Dec 2026 08:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMdBhJz7BUaW; Thu,  3 Dec 2026 08:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BFA4986248
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796284938;
	b=Kc33qBZc8aWjmoNuKuICHkc7TL3xIjt6WcGh9XxpVwVFxtTk01WBFcQ4ia35chqHa1HC
	 RRJ0/GWkNxfxC/gw6eqoPgf0rC4WETv9lsjvvsYT9yvx6DPZRm/kOABwZQQVyaeePM3qX
	 U/HuNQIlcHvNhASBm8rYBh7ymbjWdapAa8X0nCBtStpm35ZXushvQnbEqAivhgN5BejMp
	 Rk7+BHqaZ15MNI645D6beJCT3QtUNsFF2d0FDZ3KhfuUvRK7psDt9kBjWzAMwWevdnBs1
	 v2jD74FKYqIGSO7l6WSf37pfcMaedqtv1Y25TIDxwiImyOnPCc3WmT0miY+UV9Eo2Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796284938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Rspamd-Queue-Id:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DfpiI//9afbHB3tZIc2HMQGjY01hWmVM/X+OGbrl42s=;
	b=tOczspTASHlCTii6rSYGAvnWQ0xd3idBFg8ej2q5CWd2AOoEixATkFYdgcBm3k2Sq6SC
	 iJ2p05W33HVziAS6WqqxM+Nr53SfUV2oJ2ofrLLOdej44VgCJtWfkVQO6PyKkT4Tx48a0
	 9PPtpc8MC/9aFhMC0t8Y1vt12vTBONmfePuzNJiGX+DXvn/86jBPa9YPO5YzVALkp05ey
	 3XJuYlv8zZ7++ds2JRzYt/9YL4G3jl4Lm8WeBkeI95Cj++3pz8tiVm8/4mQFnNkHlYUMG
	 aYwMirMDk+Fajr8fnAbObBmxCZd3GhbNeKx/k3bxkjH7S1JsAXn5dg0LuZlSD9+VLPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796284938;
	bh=DfpiI//9afbHB3tZIc2HMQGjY01hWmVM/X+OGbrl42s=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GgbA4NC3QjUx7kx5IVoZjziNN6VChPJt8Jpj2bt+IchxMNOndjEuf4dHcjjPsn0hv
	 gNgT0Eu4ucWWnLhGxAyvEO+3ty8f8s0QLX0BnMoNopxV281ZO62Z6MfuKyM3YMOKoy
	 Fcry3YiIxzB16ZCncZEUWt6kCsyqDUnDCf8uc2+HyqS2W1hRgwefGldN+Z4tbyX91E
	 Aizxg8Z+yGnOASqQZ+gpntJqxB4nvwK5nx26AjvIQmtBgE561PbbQFsp9yz+sDwZhk
	 s0Oc0OD9/flFWDKfTrHxUDJi2HZ90qJ2r22aOFuysVU4R69PqH8lis9/e8bRKN1Qvd
	 OK7rP7N603z6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFA4986248;
	Thu,  3 Dec 2026 08:02:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EC2433E
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 08:02:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7C63A6141E
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 08:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYnHvH3sLN3m for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 08:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 566FA610D8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.42;
 helo=mout-b-112.mailbox.org; envelope-from=manuel.diener@oss.othermo.de;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.othermo.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=oss.othermo.de header.i=@oss.othermo.de
 header.a=rsa-sha256 header.s=MBO0001 header.b=LbIZz9bv
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 566FA610D8
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 08:02:15 +0000 (UTC)
Received: from smtp2.mailbox.org (smtp2.mailbox.org
 [IPv6:2001:67c:2050:b231:465::2])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jg6Y01FTjz5vNJ;
 Thu, 03 Dec 2026 09:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oss.othermo.de;
 s=MBO0001; t=1796284932;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=phGLRMD4/ynVZ5Io6WXo3RRX00dwZhznTM1Kgd7IOq4=;
 b=LbIZz9bv+GNmExbw/75XH/RMthbM3WzDlRSOUtoYtMHGjsJxLoaOZgIofxdk7hVEHagD2I
 uF0K5jJgkhAM3LRR2O8Ytiqyib+xcUai70fNbHoqbo/5+jYzBpgFPpkisYT12PlpW9+Ff4
 ZaztuwR95AalY56qKicTC+o1LjVFNzMK5KUzjARL+Hk02HFBpqF6bYfmlUNA3urlQ9l3rF
 /4eCjUD/hJzW8bMjEOv2+ljfw4l1p9bBvOuWC4boHnkzpFBVb4G8+3/4gjfKVXurG8b5//
 7nlzgMQTu+Ek9kGG7sMpI+Kb1oLuj5D9wpi6GIa0CzRaSkbT1yX2c0AaCYZ9Fw==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of manuel.diener@oss.othermo.de designates
 2001:67c:2050:b231:465::2 as permitted sender)
 smtp.mailfrom=manuel.diener@oss.othermo.de
From: Manuel Diener <manuel.diener@oss.othermo.de>
To: buildroot@buildroot.org
Cc: Manuel Diener <manuel.diener@oss.othermo.de>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>,
 Martin Bark <martin@barkynet.com>
Date: Thu,  3 Dec 2026 09:01:44 +0100
Message-ID: <20261203080145.3337246-1-manuel.diener@oss.othermo.de>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 4jg6Y01FTjz5vNJ
Subject: [Buildroot] [PATCH 1/2] package/rpi-firmware: bump to d86e09b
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

d86e09b matches kernel 6.18.66

Signed-off-by: Manuel Diener <manuel.diener@oss.othermo.de>
---
 package/rpi-firmware/rpi-firmware.hash | 2 +-
 package/rpi-firmware/rpi-firmware.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/rpi-firmware/rpi-firmware.hash b/package/rpi-firmware/rpi-firmware.hash
index 4dd8aa9a26..9a69efd9e0 100644
--- a/package/rpi-firmware/rpi-firmware.hash
+++ b/package/rpi-firmware/rpi-firmware.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  812cb64617d6ffbc76f9b8dce8237b31159a1216b31845faec1bb75b6b6b291f  rpi-firmware-063bcab6c8a90efb0d19f69d88cbbc7ec79cab68.tar.gz
+sha256  4b78b87b39210498f07e1e04c1455fb5e2960acd06fd6279c45b795a841f9ee4  rpi-firmware-d86e09bf2ee80b969a42a6145f20255049e2506e.tar.gz
 sha256  c7283ff51f863d93a275c66e3b4cb08021a5dd4d8c1e7acc47d872fbe52d3d6b  boot/LICENCE.broadcom
diff --git a/package/rpi-firmware/rpi-firmware.mk b/package/rpi-firmware/rpi-firmware.mk
index f1b1b110ce..76cfa5f0ab 100644
--- a/package/rpi-firmware/rpi-firmware.mk
+++ b/package/rpi-firmware/rpi-firmware.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # Please keep in sync with configs/raspberrypi*_deconfig
-RPI_FIRMWARE_VERSION = 063bcab6c8a90efb0d19f69d88cbbc7ec79cab68
+RPI_FIRMWARE_VERSION = d86e09bf2ee80b969a42a6145f20255049e2506e
 RPI_FIRMWARE_SITE = $(call github,raspberrypi,firmware,$(RPI_FIRMWARE_VERSION))
 RPI_FIRMWARE_LICENSE = BSD-3-Clause
 RPI_FIRMWARE_LICENSE_FILES = boot/LICENCE.broadcom
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
