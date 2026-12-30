Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1894B606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 16:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RpD8Wu5F;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Mt7GYjeM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6905340595;
	Wed, 30 Dec 2026 16:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JqvQKOxXwdqY; Wed, 30 Dec 2026 16:02:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B2EF140576
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798646568;
	b=VNteZAcvnSBm6lawqfaDwjCyInqDXSM6xg3znz5BT22LbdHVohgf+MoYEqAKfK+7pku4
	 5NEG96ZkAqgTrozeRzrc8dESGYYXMGERmaE2IkPylAIcIhqYS3f2UTBdMnVlJDm4OVTWU
	 4iipNncKoFft+zwIaKF1NzwvqItF4kNXwX5GT+OrIBO6lG7OLgjr3ME303AbCLDwkJtFe
	 HU9t7wOjYwnaJyvjQOj6RH6SlTsZ3Hk4p9X6uPhgRDVN4z+MR5gAZB3L3DmGry9+vhOFD
	 ZDMeXf91XSjWFIkO9u60BMlsCqsNzEDuytp78aPfA0gVBQZsY3UsH2CTv2bWbGJRl/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798646568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VUc0wYQH7t4P97jyAdy4rR5j+GO4CAIXeDzCyw6sAVs=;
	b=lUfk3utB3JDCEJa6RzOm79K5KjVoagBj7WRKF91db1HgyMKRQg4zZmKSTC4uc2HtO6rS
	 uVkYKWURfm88C13uEsOZjM9+qNCshL0jV9Qqk4/n57SXUj0lIuF/iyh8q7U2Kay1THcwg
	 xioQ4PwJf1d5kgzPatwYsdaJVKyrPy6WuiIeCdto2yqX4VEWUdopBHyE9BRJuuGtRB3h8
	 0IEe1+YXiVksaJhcfJ4ZJ4gcDWahY+QxAj0sm40JGyrUu3t4j3C+6NcD45eLT6qrp+cxm
	 jMl6gm7ow+g8MHG9An7yHJ3l7NsL8h2Qw9CTQaRMGyhM2OS7dLHz2RaeLSjl5r/uAvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798646568;
	bh=VUc0wYQH7t4P97jyAdy4rR5j+GO4CAIXeDzCyw6sAVs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RpD8Wu5FOgc3Ny5zfDsRh89LvP4cknrWyh6/UfG3vRuBP+yKL26/jHq0FrfzWZKIb
	 uG4/U2dB96+kc+E0y6FQLxAvncRbNmvpSPcuoCuGJloUBidO9m0SU97BgtoqFfLbJG
	 Yx0dgNAD5rcnVV1d+jtAWPc4YXOmvvZutypWIyj79AWKlI8QQxWYnbWl8cLeFhmi8q
	 KgPY9haO1WAogM1rZJ3SqVQSVIfncPkvK7QA3aZNxaRpLKMpKxwDVxelU7ESZqnYWh
	 PW8mMy4zLCvRDEvLjyfvQQDCFARSx52hmiSsvWNyDnXr4moY1C8Req77UzFVfxrR2u
	 CXGJCm0SsayaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B2EF140576;
	Wed, 30 Dec 2026 16:02:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CD072F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:02:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E27740286
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KRpDjsR1EnAJ for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 16:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5239A40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Mt7GYjeM
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5239A40079
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:02:43 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iw8OxqIVShnl0iw8OxJKUL; Wed, 30 Dec 2026 17:02:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798646560; bh=un94+z4tLL8bZWTfvfBMxshVwVeaPursGFRwrIWNwCo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Mt7GYjeMvGpk95SG/RRc2SxoTJkGytpTGRA5CHVKtOkw8A8Mceqe4GagrotZ8eAHT
 WIAT0lL7J0xWwgEkyXU3u3QAVj9E32+r0UUTOCQr8U7vowgmIIJaSkev9bOnWX8FAK
 y3zZ7FqMR2l5m4tI06+20Iw6lOlsy8ThVE3b0wwb7Nt/nQqhw0r1+02L/5G/j06P9X
 Sp5gg4ta1JdsQ96z8/JCzlLWumBWqeKsCA1CRTKefRV3CcawiynWMZ8lkUNOJh/+dv
 uH5SWZncHlRvL4FCQFEhHe4LfJ2CHrHlf05ZOI6Qn1d63T3etRG2AQlLrmq62cnnVM
 3+xeX8AkQUSmw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bram Vlerick <bram.vlerick@openpixelsystems.org>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
References: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
Date: Wed, 30 Dec 2026 17:02:40 +0100
Message-ID: <179864643572.66361.13018213895992110443@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDQXUpaDSD/InUdR6OI9cxpmjYeCrUKEbqJk1hJ+2lNOvZHKT5sC409GRVukXstBJDo2TWYLAeJNTZPGlSydvdgdKOvnvwZ2JBoEePl6ftk0/Xi7Y9eL
 6nAN4nkZNIP94x12d2MNwEpFKzjKWmJTxxMgZSe/sQYGylohcxD5jH+vtCwIxn/KvnFc3Z0w+1F6lf/M3ZAUNE+chyHaTrr+mqFcHsvkFsg0ptXYKClQFw0X
 5r1V4rRbxcZijJjTChkGUMTe0ySaWyeiTD3T+brQiVEt5z+BAqC44ICG6feGW3hQdPH+h0/68Gkiw7+LtQ4m6pyZyusM+onoOpqmj/t9D4Q=
Subject: Re: [Buildroot] [PATCH] package/kernel-hardening-checker: new
 package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bram,

Two things are still missing here: the hash file, and an entry for you
in DEVELOPERS, which I didn't mention last time. This adds both:

diff --git a/DEVELOPERS b/DEVELOPERS
index 900221c5ce..e45c8cafa2 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -595,6 +595,9 @@ F:	package/iftop/
 F:	package/ncdu/
 F:	package/nettest/
 
+N:	Bram Vlerick <bram.vlerick@openpixelsystems.org>
+F:	package/kernel-hardening-checker/
+
 N:	Brandon Maier <brandon.maier@collins.com>
 F:	board/freescale/ls1046a-frwy/
 F:	configs/ls1046a-frwy_defconfig
diff --git a/package/kernel-hardening-checker/kernel-hardening-checker.hash b/package/kernel-hardening-checker/kernel-hardening-checker.hash
new file mode 100644
index 0000000000..329726a9ef
--- /dev/null
+++ b/package/kernel-hardening-checker/kernel-hardening-checker.hash
@@ -0,0 +1,3 @@
+# Locally computed:
+sha256  2383e851b44fe74c9a5db32919b897af05f022e676e8d1184cc53594bb9b344c  kernel-hardening-checker-0.6.17.1.tar.gz
+sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSE.txt

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
