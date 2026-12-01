Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55B2606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 17:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pS0BVVpB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAx93uKa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A617B60A86;
	Tue,  1 Dec 2026 17:33:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nhqOeAnpB4i0; Tue,  1 Dec 2026 17:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8076E60A74
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796146418;
	b=ph6GL0irv4PBa4Dh2Znq4NQ/o4ARlEizVkXrnT+dpIm4knN0dOYX8On+VUxcZS9p9JRL
	 WxeBUhWxk+tZT8EwfZbPrXUibtWpCg00EO6IgqQhMoH2sB+0WmvgSiDTZuJO3qSJDhQMd
	 Vj463RkpZvDAshnMJ6Oy3n+3Wf2HshQNVy77O6Enbg30Pg5zyITtTxK4fdbRH7LgAiVFQ
	 Ii9/VynzUlwhNpcUtHxgQW9qYzgarlcmPxnJMBVA3wCxNmKta0jKkJKPv9/6mXrAX9czj
	 Xc/wy8NyFIY69choXdafyIix1sW3/0XDUJADiTiwZo97N1YrXzeaJ9geJvx5OQ2ZtGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dGxEbyVzc5XSHCW2ZivB2eLNJJbGJ46t/eAPaBbq4UY=;
	b=M79an4jhfMxNnm7jjqmbIvjb6Wx7AXqYInTVGzMPd9tlkqYPyHKHx29+L35LflviVaSk
	 LCBd9Tar7zSbLI9foH6Rvjp0v8E15SyXkso8XY0oZhQ0KMXcOvyBJCQdef84SLyQDP4xH
	 ga9YspTzOxMdpA5fnqHVAzwHxZxeK1PD3y+Zr0dxTDxkOxfzcf6Ha5dVNhEy7gYU9bvJk
	 4xl1KwLn5h+Z9OS2PAhVLhOiutdzJFQs6xJid6gelIcTF81Qh8LrvMt5ZJj8E8zWcQz1G
	 Lfgy3YXelF1z69LyMQs5Y2RziroZUiALEoljDEEJWI6LPm78yL5sgSvSgHMiU4M+m9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796146418;
	bh=dGxEbyVzc5XSHCW2ZivB2eLNJJbGJ46t/eAPaBbq4UY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pS0BVVpBEmmmKywdWWp9BZZ9l98RFSymgqeLWSWU62qdGUrEGBPAtBwoRp3KT6Oza
	 V0GB+S+WI2BVHiOjMdERjFOseeZBdOenGKtSUUFtmKCU/W742478FppZlWexdOAwWX
	 0y3CTtGuVs3qDuYkdL/QNO9ZYrFX1+PrMBh/hjxhj5lCRXsmlSqRCEweymmVlu/Rxc
	 Yvb9u/tV2gHh20tGqJML14mZZA+fQANHNNBrr+U5pD/VQRD7eP7AM5noJuZPc0sBHS
	 5cLoJzwokAStvLmf1243mEfBtcSK68Ne/P0D+F/jTj1Jz6hZkQpJbvPgQFmho8wUGe
	 tssyg4xX6IwsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8076E60A74;
	Tue,  1 Dec 2026 17:33:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99416A0F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B1B2406A0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z2KxT0kz5vME for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 17:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6FD474066A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=maxime.leroys@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=leroys.fr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=EAx93uKa
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6FD474066A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 17:33:36 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-48dfc0421d9so10837547f8f.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 09:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796146414; x=1796751214; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=8xQFETj8VrKMnLpErLJ66agstrFGF7xA4nf/MIvDMdk=;
 b=EAx93uKaFakvsV/071Tc0aXoePyXGj8Pgo+yGWmfDO3YcrUfg90xCwU/uLscJUrogY
 GNDH24qHEXLr8erY6HUR5wKfHIAWcnxWhM+6kNXyH69ReFPUigCEYq8rK+MLW+veUvZa
 fkSPWZB9tiny7tiBwLEmorq0XnREdMjcNGaDn+PE/wuKEQSqSPXDMv/tbIaReko3Vjcl
 fq1UHjS1Yf1QPM808tJbivlH3T6ToSRd0e0zoJOiFIqn3jFX9xHAP9BTehqx1+ZR/c5O
 CRGfqUmMaomON5JZpN1+dOmUoc6CwOypU9CCO+JPZ5tc7pal28Nk8GQFhPoAoo2Gna7y
 xSmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796146414; x=1796751214;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8xQFETj8VrKMnLpErLJ66agstrFGF7xA4nf/MIvDMdk=;
 b=TWn1PhGyj/gc0CpQgH0PsFQgK2Qgy6E88CV1BB6ROHQIeh2YId9nd/xWcmRXH90j4d
 0B/Uq3Op9tXTxamhf1hdHXWfqGVUPkEfHrWM/N0UB4tUns1S2AkMzMNKoGgFFQzY1p3c
 cTkW/QTuVg1375ueV+kCynTvjE3a0ZRPR+o5YIFapmdOljiISl1ifj5KonsisYs/+jxu
 Kv7tGEQt3wqxksN/reb7NZv5gOILx0vlHpVnWJi6QqaiREg4pa35aCGYT3eKiKT9IYvV
 XKY1xx1f8UZEequQSYrd+u4YcTv5+dS4nJqmtHOU4exbjAl3Ch6m5Z67DR9rHS2AbuSo
 Ncvw==
X-Gm-Message-State: APuU4Z/Q2O/gja/aVVYn24T2uwdiB9vSemYID+MGbrdW2KQjqpWGADCd
 CfNGRSwZbT2SI51rdIbcyWy5KVzhKPKAbBaLPHzn1632rWSRdOq/zxJKYJPUXA==
X-Gm-Gg: AZFdTZfw1dVTm1s/c+qLvBbXv2eZ7TWfJV0MXJSOIJblrkjE4ZCou1BciU6RovFbagT
 V7ymdZ4/BgB6N2CrNVXN0CPgts7Z6ChE35o+wg+RHY/ZnNKGeAVjn/wxLoLYpH//jG8kh7HORiT
 tdJkPcRwiJqnI5c0m9haEAIZ/xWYAaeKKtxcFZ5IKYoWZ8O/HWBwErOlZ3rwbzWUKitmTvSFXjJ
 b1gEBghZx6Wq5Pkeu/InojCeR7maMUoNa4H1NW55jX7UV0jllLrjiSXd+4D7BG23Mn5rB5YIRm2
 fFiD5b2BZVYPf95w9QeALrkp/ads0TA3pVu1snwnPgTGoNwe2wjs8hcL2XKxaT70K9Ga+DGfETj
 tSb59Rt7R0GKhgTPgIH8dYYUCjcAvuXmUcnbmEYN7vF4Stm9hKgTLpIKsRbpLVLaNMPqYzJEsLV
 VAaq14P4PfA78z+X8KAY16+foTJfx+jmTi39wtxJ5tmnexQZZTevH0AydA87cI39CZfLlF1HFlH
 vFNA442Mdrf/YabSIxTd4rraNWVnaCv7DfpdF6wXM0G72cyKOWdi0ePzch0V1j24VCfqUmRTJW5
 YNtxbEmsY4W4d+pFiUYUdYKiu5bp57Wg2o76dQVMxW+tPOpxaSw9xy8hrPpn
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id
 5b1f17b1804b1-4bb88824a5bmr730439615e9.13.1796146413928; 
 Tue, 01 Dec 2026 09:33:33 -0800 (PST)
Received: from freepad.home ([2a01:e0a:1248:bd70:2b70:3754:2db9:d851])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbcf2c9e64sm24521125e9.3.2026.12.01.09.33.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:33:33 -0800 (PST)
From: Maxime Leroy <maxime@leroys.fr>
To: buildroot@buildroot.org
Cc: Maxime Leroy <maxime@leroys.fr>
Date: Tue,  1 Dec 2026 18:33:29 +0100
Message-ID: <20261201173330.2841118-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/grout: add optional frr dependency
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

grout can build a zebra dataplane plugin (dplane_grout.so) for FRR. The
frr meson option defaults to auto, so the plugin is only built when
frr.pc is found in the staging directory, which depends on whether frr
happens to be built before grout.

Explicitly handle the optional frr dependency.

Fixes: 5f6eb0855a7d ("package/frr: install headers on staging")
Signed-off-by: Maxime Leroy <maxime@leroys.fr>
---
Tested with test-pkg:
  BR2_PER_PACKAGE_DIRECTORIES=y
  BR2_PACKAGE_DPDK=y
  BR2_PACKAGE_GROUT=y
  BR2_PACKAGE_FRR=y

without this patch: https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3137903550
with this patch:    https://gitlab.com/maxime-leroy/buildroot/-/pipelines/3137904093

On bootlin-x86-64-glibc, bootlin-aarch64-glibc and arm-aarch64,
packages-file-list.txt shows that the following file is only installed
with this patch:
  /usr/lib/frr/modules/dplane_grout.so

 package/grout/grout.mk | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/package/grout/grout.mk b/package/grout/grout.mk
index a59ff46bbe..75e4cb10b9 100644
--- a/package/grout/grout.mk
+++ b/package/grout/grout.mk
@@ -27,6 +27,13 @@ define GROUT_LINUX_CONFIG_FIXUPS
 	$(call KCONFIG_ENABLE_OPT,CONFIG_VRF)
 endef
 
+ifeq ($(BR2_PACKAGE_FRR),y)
+GROUT_DEPENDENCIES += frr
+GROUT_CONF_OPTS += -Dfrr=enabled
+else
+GROUT_CONF_OPTS += -Dfrr=disabled
+endif
+
 ifeq ($(BR2_PACKAGE_GROUT_GRTCPDUMP),y)
 GROUT_CONF_OPTS += -Dgrtcpdump=enabled
 else
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
