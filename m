Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED17606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HdUN5dfW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtWUN6xz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BA708100D;
	Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfspTDzAVLbr; Tue,  1 Dec 2026 02:02:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B7DFF80FF8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090522;
	b=dqivbGCUpnKIweUqvQtehg6re2s2DqFq1IFC33fdleX09ptnUp0yTfQ7y6rvIoL4kwnz
	 wlnxTKkGVo3olDLxfy9iKMKhcg45dOuwsqjok3WKAvmrNBx+HmExJAP89YzoDoziYbBMZ
	 NaJcQyREbXQQ4MZadhAgfO2Rx2XKP94rDUzUiTrTO2kd4lQWYvLoSrt0zsNTZ/Ukleybe
	 UsWEvVll0CQUWz3PyUy6Kk0HOh0Wc4eTKDDd0ppCDeyEM5X5UcKBgwFDRDa+p3MQUoQTa
	 nDp6qlgqL5JWmRqqpCWA1s8gkhBhJD0UZGsUENczXqR9h/6iZsBx0Je6E2XYl2pXP9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=MCcaqPB7yT5N4N0GbRJ7y629fMDrBa1yvsetuwXOplA=;
	b=J57hvVaz2Zpw+C7cLTei6AxeHmnHAqwtVHN94Gaj7IaRHEsbff5KDn4kwukGH0Ioc2aU
	 mPcziTyQBP5CVY3i/kNB7BntoaELNKzzokywWbQE3z1dqWCuxbXe+jyWL8gOUu2I8jgXE
	 Q133DFOv2X5RCRwdeGLmYGq4juqRzvbjBbzEXlbPqhd6qQU+Ar8psPIhKsEc9wdS3r7bO
	 oR9qhEhwiV3Fzpu9tWDMGKPaEWK+L6hx1Mm2BB/0whTE2kKJ/CBpINGAC/RJh5uL0xkOt
	 34hB6JE8LQAn3wTPgfMEMoSAi7XQSUhj6IC2ADp/xzZwkMYzYOzDAwy2Gm4D1qb110A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BtWUN6xz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090522;
	bh=MCcaqPB7yT5N4N0GbRJ7y629fMDrBa1yvsetuwXOplA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=HdUN5dfWSizoU7YTRSJm8qf6NLqdZ1zB7Hj5QHbXukyJZ4/8dNMX0dAQ2imQNqYa5
	 4S1R5kbuX98Saap2a92Ugu7LHvAH1+YgXHaLMxjAbVJ6ad6lqDflpdSqiJIagFYQVT
	 ckhbmdtuisUyHKZRDd5g/4H8eHr21Pimv8QWszed/hUd8JNcX+dBHjz7sOKMbmH8K6
	 RiZxOXvKq4tgJncUmjtk7MiFqdbMIQwHmp/sHCNeeiBqffMGy4WslkPgktKSoux2SK
	 g8m+/DxjNNS0okFwie5tIVi551YlIYuFhLUOhUhieoMZxfP9/mT4nrNMqATn5HozvU
	 Gyi15yR9Pi3uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B7DFF80FF8;
	Tue,  1 Dec 2026 02:02:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 70586D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4EAC78100F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eb3wKwZ3JQlp for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D35180F7E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BtWUN6xz
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3D35180F7E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71ad1db7e31so7552518eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090515; x=1796695315; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nPols8j5KhMF3bLvbiCKcxGDH+ZuP2e76Uk9FGfO99Q=;
 b=BtWUN6xzak0JnFq1GMzU5l+JDW9F7bLxlH2w5P3lS7qzyU3Vv7n9og11X+PxhM6RMM
 HNWmaaApX7bLXTBUqEDMYB6G0xXF2Sd39/3Kp8TYWUzVhtDEKhaSsrpzR3UophwixR3N
 R/rzZtwRkQSmiRcj2eV9SP69YfbX+hgP5Nhj2pbyZ16gxuLVJdz8WYEmwEJd6E+N125A
 k4/lmI0ml+lZLy+0CMPrBHWQJRPIQRVLEfw8nGekYrdo9LF7dA5B9rB+p8uCzBVm6ei1
 hQ8Ia+Mz93r7nSFCAl7Qz/9da9tKYIRPRfkt7LSv9dJrS/nHMStf9UPGmNMY1SbUZCG/
 iznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090515; x=1796695315;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nPols8j5KhMF3bLvbiCKcxGDH+ZuP2e76Uk9FGfO99Q=;
 b=1tQBVWpI8vmIeBqKU7U3SMWsHzCLWHiD65aKk4avLkz6Ul88yMN5F2jMRoeL6qxFgo
 oKkR2gCRuS0TqG/53cJ/HLcfY0FKkqbaBl3QmS6PewiTEKylc3K4clxCsiXuIA4sDvAB
 iaFmJ8D5xkVanq0o7oGyGu5RVCs/5Kle9M8oIrZsTBDZQorstjWvnVBrWG9ff1E4ZABy
 LurtLhcyMJks5f4zfNVrq8OTCo83ucGf93Q7Liyyy66ApA/ZvaxTuX8lmqGYZr/Yq7W5
 PC53aUZI2BK4xCr78cn4BoLur85jPGY26ftAzq0AipJ/9pGJZuHXpuRt3iKsuluparXD
 +qcA==
X-Gm-Message-State: APuU4Z/AeOltDlNnZN7GRXsOXz99jVpIICgIAXxXuaFw+tCSSL9wkJOc
 vo/vEiFihVHO/TuDOPZMRL3t50KzA1kPmooKvVnu6q9V5lU0yK65oztDYbh3VGJI
X-Gm-Gg: AZFdTZdj/5NfGM+O9UEVbR2dBROvKXAIK4DKDdj6JIg2twoAyoFZumuJofhUEF3/skQ
 pv1Rk+ByeL+Wrrg0rJWOIdPgaVr1etyRaUMA6bB5VYyHJgpf54O7yUDAANgW/4TQF2Q1kKOoi8H
 dZD8Kuye9KiquKFIGtThhlR3vuo31+oHXqGSmqvX2XmT0E99XvCSxRHP27az2S58mZRjK9ziakc
 GQ2HwgIAk1HibCROjjtkdGRL+1AlkDP+kBF1muaZ7ioCMtowdoTg4JgdApMFtqOOLEYmiY+xsc5
 J2qV31QNUbvzo0UIsOkIjkxrka0FYRv5p8cf4jF3RJrjM8TryPDHreJhQllH8shtly91fIDJFhO
 iNy4FbZ9puM3iwCc790baCOd9t8SFOCXIjrN5DoSD5ZZst/lgGqDQfL7nmRgXf3QP+RprGD30ML
 DjMsbJAREYMh8W25axfB9VWXJH7Rqu8xtWOGqyiwlolU/3i3Vgii4o2IS7Ss83x+DR/1sPCdorP
 dFADwZzhGtYQ3Np0rz9XW+blniz8TQpgnh9pZZDr/GpB1feH5GqmsJdi/Kl2aFaHR0u1sNZGO3l
 /CBypf1LdictYioY+vcinKV2Zj59nUWjVYBpbVRA+gAZqfaHP/2cKJ4tuAxVPgaEFn+/f6kpCFB
 wcPAPT397mpB9q7bPbgu4c1anG08aoebTomjQxGyHbjfX4XuzQkTCRlQnK3ZIHrLWtJMyv8hEML
 1bO/zrWU9M6FjvUHzBBvOHAfR4Mje5pY5auoThQfq/wxlJ8oAg9G4Vxh470lDRVf0zl2exGjgDF
 GeS
X-Received: by 2002:a05:6820:80c6:b0:71a:cffc:abd1 with SMTP id
 006d021491bc7-71b326d0873mr24174539eaf.29.1796090514690; 
 Mon, 30 Nov 2026 18:01:54 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:48 -0700
Message-ID: <20261201020116.1873731-23-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-humanize: bump to version 4.17.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-humanize/python-humanize.hash | 4 ++--
 package/python-humanize/python-humanize.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-humanize/python-humanize.hash b/package/python-humanize/python-humanize.hash
index 03ad44a5ff..623bc6fea1 100644
--- a/package/python-humanize/python-humanize.hash
+++ b/package/python-humanize/python-humanize.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/humanize/json
-md5  4e367e1d34263e88451d0ff700a6a6ed  humanize-4.16.0.tar.gz
-sha256  7dc2244a2f84a4bfb1d36c37bac80cd78e35cdc5c119206d87b018e1445f3a3f  humanize-4.16.0.tar.gz
+md5  916eed1412c85382f8d7c9b0dd4cf633  humanize-4.17.0.tar.gz
+sha256  1d6a36c453dbfbb3f0b34601d2e0b4ce5d48d780305cd45714843f0068fde6ac  humanize-4.17.0.tar.gz
 # Locally computed sha256 checksums
 sha256  8ba6c18112a431400ad3c743f70670079b302545d98884fc2f28a91c383a0380  LICENCE
diff --git a/package/python-humanize/python-humanize.mk b/package/python-humanize/python-humanize.mk
index 81dac19f2b..82b940605b 100644
--- a/package/python-humanize/python-humanize.mk
+++ b/package/python-humanize/python-humanize.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_HUMANIZE_VERSION = 4.16.0
+PYTHON_HUMANIZE_VERSION = 4.17.0
 PYTHON_HUMANIZE_SOURCE = humanize-$(PYTHON_HUMANIZE_VERSION).tar.gz
-PYTHON_HUMANIZE_SITE = https://files.pythonhosted.org/packages/0a/ea/13a1ef3c12d12662905801495283530251918b70d62d368f1d2e0272c70d
+PYTHON_HUMANIZE_SITE = https://files.pythonhosted.org/packages/d0/a7/5391f6db94bf16289ca63ce2632eef2eba7b9991e701016ac66f04539d47
 PYTHON_HUMANIZE_SETUP_TYPE = hatch
 PYTHON_HUMANIZE_LICENSE = MIT
 PYTHON_HUMANIZE_LICENSE_FILES = LICENCE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
