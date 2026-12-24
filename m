Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A40B606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PaQEeM05;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BMjDPr+g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47BB540D38;
	Thu, 24 Dec 2026 08:06:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JQcf-c8IOQvT; Thu, 24 Dec 2026 08:06:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4BF2740D2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798099599;
	b=oN+uqJMmrfJv+kaUGOBOrsPUX7iT+cAsnHICe5T63stX5nTOjkS5oTemzObLcsB+dnDg
	 QzusHf5ARSr80x5jqyiKHev8fRIf+hkTYF7BxdbId8EcQSEPvPxWcANhBCRS1F4SpenJ8
	 RI/9ySTsirU6QOK19D7Hg83UXP/X3Wv098deNIIrgNEsdemWS81gR91i/DifpOLGPNFsi
	 WtqVCBKSNP8agcDJkN01xjLl3gk4LaPzwNAbDAldQYN/RVr76dJPmlX57ZLdJdZ3d1IfC
	 GEpjbQOA/5N9mdsippCsJvu78820gpkOJQWMvxhfofztGY8/1ye70cyGvmc1FHG7lZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798099599;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dBmXiQVDWQwmTfKhRIi5ih5TMYw7JwjdyEZGRFbne3w=;
	b=aNIC+KdHLPBXMI9jHI9jYp0IHirgMRgBRXih0zACFbIVgfx6gg7krj4w/sy8t9/hg7Iw
	 pTcV+zCQnr8X8Ogk4LdNswAPdtHEFAcwkTlUwwe3faQTOMHs4yzSUma98P4zjl+OdxlDG
	 xZf2k8+FFn9Epnc+bexJjma9DnT4idybJeJLmdlb7D5wk/7kZcBceTBf2Osms23zx6yc6
	 8h6UvKV+yCfoMcHlZEjlJl9VxlzlBeLBsZQMF0khn05FaSfjXtOFU99QxK+inM/JBM2I+
	 2JfodmsBthKdoJFryUPow83ghjDX+l0TwENxIVFMO17XzaCeWqLZVGxjtVJTkOTv2wQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BMjDPr+g;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798099599;
	bh=dBmXiQVDWQwmTfKhRIi5ih5TMYw7JwjdyEZGRFbne3w=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PaQEeM05bNbXRWxDmeaj+Qo6WxI9Z4lGLSVia9SJsdKSwNI/cYISGVojVChkPVQmu
	 3swbi+AnC2LUCx6Gj7QbtSMI7LOhns48Ooj15e1ufqbibAi74dFSboW4o11rHO0f2a
	 S4DQ5jvRtpgA7xQuO4ae2n4b2nBfHYxOZHRzCvlJp/Uny24npT/pBXev+fGPgIDVFy
	 bryHXLWtvwHuRKkPkklowcRZJrT/k7jmPd+1ykr1LhCZUBw+cCal9HtbCdtKQrEgjI
	 IvK26tuI4V7WWM8s1BJgqCGRCZ/WtgrloBBO20b2QYIvWVwDCROBwfE57NC9xUu64e
	 jOzdhI2j6uanA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BF2740D2C;
	Thu, 24 Dec 2026 08:06:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2242CD35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1018940CE2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m_ZkaE2Gnts1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:06:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9DEE40CE1
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BMjDPr+g
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B9DEE40CE1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:06:32 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdqIxFYmT6VShgdqIxmZ8q; Thu, 24 Dec 2026 09:06:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798099590; bh=VSXLPEClkv1+JFU/9PUyz+DYyppbVwJClh45RLnuwoQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=BMjDPr+g8f81Ou1aOEQGkv/JykB4cU0HRk5Jfave/AT23RUroxMlLelSGgXjVaAo3
 ZPmh7VqWxRhYv6VmP9jqB77kUHI8la2fgHXyIDR/gpL9b9zLyHZC22ZbdxdBFGqmRr
 C/khlUAwkNcd/nWRnDmHOlx2fBvIzO27ilqJwoR4RgvvVSB9uT91yBcEQ4BaP7GNjC
 tFoDW/aN8LXfvdZ/Qljd5EDQdT1QE92awXyeWNRWSGLbHLWH4pfkYaAddIwehXt44q
 YzU1rDXppUnKlzhuQj1CKJCh+87B6Xajyn0vdYa1MDxLR4BiSaCX49Jto+8oRmCIX3
 UZMoplGG4I4cQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 24 Dec 2026 09:06:25 +0100
Message-ID: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIztS3LJhz28fSPwP8bIasQUtWIS1JjpChgFAHoBTBtgmItij7AXUXnEi9+XFfHLFgF50w+pvC25am2Wf4ABhWTWGDUXqJYrL0nIDSk+19z4r1wYDLUl
 +h7cCtTYvVlhaeH9updPLLAS4teEQarTppHalj4DkEnaup3NofIg0PG8iLPsb+sIVXmu/3DoGwXQ2JdNo8M6MANysIdBOxvvBKvyxwA6t2OxjgwD3qZpVeen
 +UqjWVv2lmkbsSyaj3zXcsc7tNyyeF0PX1dkp0nBXKQ=
Subject: [Buildroot] [PATCH 0/3] Disable the open source Mali drivers when
 using the Arm ones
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The open source and the Arm kernel drivers support the same Mali GPUs, and
only one of them can get the GPU. mali-driver and sunxi-mali-utgard-driver
leave panfrost and lima enabled in the kernel, so the proprietary
libraries may not work, depending on the kernel configuration. Disable
them from the packages, and drop the kernel configuration fragment that
two Olimex defconfigs use for that.

The new Mali driver packages of this pending series already do the same,
and patch 1 also applies on top of it:
https://patchwork.buildroot.org/project/buildroot/list/?series=2759

Patch 2 has no Fixes tag, as the package is older than the lima driver.
Patch 3 needs patch 2.

Giulio Benetti (3):
  package/mali-driver: disable panfrost in the kernel
  package/sunxi-mali-utgard-driver: disable lima in the kernel
  configs/olimex_a20_olinuxino_lime{,2}: drop the lima fragment

 board/olimex/a20_olinuxino/linux-disable-lima.fragment       | 2 --
 configs/olimex_a20_olinuxino_lime2_defconfig                 | 1 -
 configs/olimex_a20_olinuxino_lime_defconfig                  | 1 -
 package/mali-driver/mali-driver.mk                           | 5 +++++
 package/sunxi-mali-utgard-driver/sunxi-mali-utgard-driver.mk | 1 +
 5 files changed, 6 insertions(+), 4 deletions(-)
 delete mode 100644 board/olimex/a20_olinuxino/linux-disable-lima.fragment

-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
