Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67EA6606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VOiG/AXK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=iEFeiOUl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35A0F40B6B;
	Wed, 23 Dec 2026 14:52:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rpydG2huSgC3; Wed, 23 Dec 2026 14:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F3D540B6A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037539;
	b=jx4HGCoLrOKrp+x62bJI8qDEa6f3JyUyEMx3Gz9Tvcz+ZuH1dSEW6Sr2LIJaQLvtRS4S
	 3ZoxhCC1y8nU68HQ/IzKWivdNLluLavW8qvwazhH/zAFP9/Tm4vr66nvDaXSBjK72R8vC
	 vE6BKeVaqhNyehe28uvVk9WcArm8ARerpY7F/oc9QHkY6GwnYbapvZknVGNe9UZV+3zsd
	 SjfPSq+dZXcov6iXgj2lcndZiiQC5oCrdoV4WR8pv3VmOO3hurBrd/nHtNimanqWhYasb
	 epWgMFRMpyyOgpugASXwPtqmQzVbnEHzvjOnTdEDBBz2g9ThtFo81cyc8nypqakFLvg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037539;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pPI74jTj8qvxwf4EFzGfo5Pr2HVq2P9rypn0zsPskCw=;
	b=QoWzeymqHWhfcY3ZjTOg3D2O+6hCI2Q4aaVqIweLSBemW1/5mbsY9ox44Xhbhy553MVr
	 ek7INIAMCd58LxH0uq7vK5HyME54lSRrcgpuny/X74EmsHpx6GKN43ntNYz88uHuKJGjL
	 C4HqZ/I88vA+a6yqsgeEzOCeBZ0wgGH1Kdz+PRNC2d1LREVF/yKjqROYfWJ2ypVWqdmRX
	 suW5Ztunbt7Tu4/RFtSTlLan8qHCU4KIpsJZD0ZWNAxeBQl4kPjCVUXGdI+mqxZfXpx51
	 gqZE0sUgpN9GUfLdO2zBT4o56m5Npo8CPnRrvxG2P0hTIKdlFoNMhiJdmteCx44HQNw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=iEFeiOUl;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798037539;
	bh=pPI74jTj8qvxwf4EFzGfo5Pr2HVq2P9rypn0zsPskCw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VOiG/AXK5wF6oWttcXZITHWWWAJ/PAwMUAb+3X5arYkn9w/ci5PRshFD2XGIENb7X
	 6Um4ngCKuJnGABxwTjNDQHVZhFXKoBMqW5osbT2++mqUB5uCG+PnebLastJwwceQZy
	 pgkzvdiwjOx55t6OjAeb2fQzcZNlAPIAm6Y/JJLdhlS1WAg1KSIXTVL3T2gvNifM1B
	 /e6/Txx54FpbOOAEfNVuCEb7xNKT+sI/P5eKZESIEXo6SHLwGyCVxFq8lmhgqxhdIX
	 24qobp2e6Brxu/O6NqufeDtyUpGgJoNPVhl63EVh/tmeXMqtmE5XWznbA4a8+X3+HX
	 iatrz7+dL/jzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F3D540B6A;
	Wed, 23 Dec 2026 14:52:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0494A2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F365040B5B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fSFyIuv5P6ju for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ED23740B3B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=iEFeiOUl
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ED23740B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:13 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so11791205e9.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798037531; x=1798642331;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nXqxAwWtFi/u+bBF1ZcIBuOuYraXhcf+3zkRKw7RGSk=;
 b=iEFeiOUlQMJ38QrZExUx33srwn9BI9e3RQHO2kvGSknojLmHrN3YbeWJY3WpNGAEYn
 HoL8eEvkO2jIjDjmn6Ix+StB8jNkiHtP+9XIp1bCJLyindeNIQd6vFPiGAVgad/Gr9QE
 fcWoTp7XzRcrokupCkiA4dXv/0w7X2o7RQHbo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037531; x=1798642331;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nXqxAwWtFi/u+bBF1ZcIBuOuYraXhcf+3zkRKw7RGSk=;
 b=HNtN1koLqSTfcGYafOQYk8B3YKY/FwpR1DCt4J3QMaATZj00DlVxQjvsjmJpftO6Vx
 SOSiasU+pWBkuYYgH2zPNFiG45qBpCp6u+/WLZRp+JtVdqrdjKlVvuM/PLsPd7Rw47P+
 TIKp/qxmPCoak1/op9rH5OUEoSEIxJONlSQYAIK/nOxQa9LnV0IhHD8uGcF/l0XdpQqY
 +fgpChjBK3MVkkm4qJW5ywWLZlzUxDUjTsMc7VrDpzjek9Oc7essWebbWcPhxTxTY2jw
 pV+mHArYRyW/ntlu/zJkXnG53YMaVfXU9iZatlBF94+xM+jGWmh2dsutQhNI7nAo/63J
 amtw==
X-Gm-Message-State: AB4q+uHAoGdX1iU6oxBXe6sOLOhxaneH7wvJMb0GG4yesKbb65vTzX3a
 3Otsxy8haJiKS8tp7ZWpBbNGvVIK1aDl6ZJvYvZ5+jUXS+4yZKiMiIF52uTxfnYRTy+PEd9cARF
 6uAYKa0s=
X-Gm-Gg: AZFdTZdKvxh+OHLZX0OmdOPQA+fCajr0Jzcv3r2haPai3OjjIQC6hX+fIYQSDU9cEMW
 IiA2hrQ3iUgr4DzO3rT4+9XXA8hiRlaLFbMIUAhOGSRqgrBgsz/DzuakTKnaMqfwGFpl1sOp4Xx
 zn6rnp8LSPqP5PHyOUm9rILkSSiajBQer/3EIHWpXgoi1WOu3pUkHQtNoxAjiCFOF50Omx5GpBN
 bzBu0286SQPgWsBlxvJChjXGw8rElAaOe8axSah5emxjQYDHXderv7L48Q3iltfIpfDEjfT03RP
 WM7A2DfUGrLrZ2bnmuGXkf3jBrASkBk1MgKqNthbVRacw+vGTyfSyL8iSJSD2Q1dEKfGYmtqYSl
 PyiDjI35T3D3VRzqRTypGSNiyCIA81/GfsJrBnVm/GJzldMH5wiUQrHj+e7we0mQGGpdovaM0D7
 bcwZq3p85XZYwyuEwpignxiJ3eFJlF5SkYNTjsgfpQmoMmddiwEH/3XLd3dhYqAViZJQ0ry9hyk
 zx6dNgmRS5ZlfcDm1cPUYedwiMymnm6ViE0Nfz6+jrL/lO8XQi9yPemtnIpQhZWm/ovxMHBXkA8
 22w34xWByV+K8GeC7AUOZ3gZz1NJ4L5KisJ5G68IhNu4x35t1vFwNhmBwSBl11TZwwN6+yakIdH
 kyvp72TqViArEXFvtI+BC+gPkFsfAwdCiP61rqNInnp5innVK0MApjAOmMBSC9KO/cobcGUTGPo
 t/zLHT8x+/vbjpsdReXdDcbg2b9smcQ3ZRmaZxhI5U0C7amMpesTgGdyuLwADSzgqKqbF3nyU=
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id
 5b1f17b1804b1-4bdcf8beb35mr110681635e9.10.1798037531633; 
 Wed, 23 Dec 2026 06:52:11 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29884135f8f.30.2026.12.23.06.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:52:11 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 15:51:51 +0100
Message-ID: <20261223145152.30176-5-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
References: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 4/5] boot/arm-trusted-firmware: add
 stm32-ddr-phy-binary support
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

When the stm32-ddr-phy-binary package is enabled, build TF-A after it
and point STM32MP_DDR_FW_PATH to its stm32mp2 firmware directory.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
---
 boot/arm-trusted-firmware/arm-trusted-firmware.mk | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index cc4785801cca..f096e197d461 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -163,6 +163,11 @@ ARM_TRUSTED_FIRMWARE_MAKE_OPTS += MV_DDR_PATH=$(MV_DDR_MARVELL_DIR)
 ARM_TRUSTED_FIRMWARE_DEPENDENCIES += mv-ddr-marvell
 endif
 
+ifeq ($(BR2_TARGET_STM32_DDR_PHY_BINARY),y)
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += STM32MP_DDR_FW_PATH=$(STM32_DDR_PHY_BINARY_DIR)/stm32mp2
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += stm32-ddr-phy-binary
+endif
+
 ARM_TRUSTED_FIRMWARE_MAKE_TARGETS = all
 
 ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_FIP),y)
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
