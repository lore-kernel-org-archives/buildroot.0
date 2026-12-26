Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4218A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lzV/L4y/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QH6MTlMi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 047B580FB3;
	Sat, 26 Dec 2026 14:07:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K4LHRmx8du7q; Sat, 26 Dec 2026 14:07:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2685D80C80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294021;
	b=hIxhLJM1ws5NmdGUsTfiZ7FMuzgHqDdLfyYQBL9JyVgYPBdJkaDjqxB4chWLuggRYPGp
	 DpiKj+mEy4+HpvN89sXlqmkWStAj5YLJH3xhb1atyVYOOtTU4ZO7sMVnQ6BzxJvjUlf1g
	 d7kW6yZBgCuQKNGUmwnRir1nkSVYkYOCB8glFp4s3VO810dsXBkWUgFwk+1Pf0s9hbpD5
	 zqvWN73PqpxG1GfkF55fxtPTOdz33D4daDMPSMlxpZDPBu6v9stlymf+iHoK3DiX04/Dx
	 0XR/NmgIMcRQb/UV0p9Klj/imLIUCOwOycQedh+3KWo7ktDtmbce3foo0+reLTGNsBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294021;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xn64o8UaVfFtTbe4vP9S4sdX6XNTliWTmjope868QHc=;
	b=Uaw/KcffhV9OKRbUhX5kvpIMLmKlg+tLdSrNJLcs9yrZk6jVGqUvzVzB7CD+EY0Xn6fB
	 Ho+2zK9RTjMm1Xn8u/4rYhFcSZS6E5ucB8FC9URTBJtFavq5JkTPMr4Bu7P8vMWH4npAv
	 S8+s3DcAjmOw6jnOgRhhuR9hM8bE21jRePDBtU1sxZ77L62bqK1DAZi6F/coRnISYhTxj
	 tPPsP5jm89TaqJuuAz2j/BdH0AHe+036GZt071fxrsGVmrUUdpWPofBe4fNj7yBACq3GY
	 PUTEZmYHFm/iSR97b5+YBsKmZjUjr2tnEYAXb+xHYhwxwGdOlDysRW5ZCOvmhpvPjeg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294021;
	bh=xn64o8UaVfFtTbe4vP9S4sdX6XNTliWTmjope868QHc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lzV/L4y/8vc872bnBK+fz5eZZSWu89HH0RfcNNjHGP6jAc9hm8GQ+S/p0jb2g/Pkx
	 UP0kjuLGKEJFLZRXqm5d90oodBBQ1MgjU1sjLrbsHV9ZDP64EeAjTJLiNEDsFJZtks
	 MRTlt6QnB6gf+ubYdpgqYnyy/1pbdye9QV7tIN5XKz73ii9nXwlEsDc5OTOlCT62ne
	 JYA+fyL+NriLlFQT4aN7GkHg15rjxV5N9F5rdXrm7HERmx2h6nnlcoAocIrFFj35zl
	 n2U8n+WcHseZo9fn/DO/ocdWrFAbdf9U0vPCSD7muIDd2Xt9K6YMCBpire99snegYf
	 FscEGL5mRuySA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2685D80C80;
	Sat, 26 Dec 2026 14:07:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B7A51A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 21B18400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BCL0V4bYEUHR for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 45FBF40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QH6MTlMi
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 45FBF40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:57 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQ9x7Wvact6mhSQCxIJbE; Sat, 26 Dec 2026 15:06:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294016; bh=oH3Np5ri3xT3GwP1koD9bJXhUnbuSz/ybgLDwN9F7Yw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=QH6MTlMiQJXe+xZSbEyPQG8Fx4NYArGIh14THKNEDasRF8/Y953FLba6AQ9qIADaF
 scnj4AwnMwTXXOUMUc1tNssCqelxnsC0PHTMRCF1Yl3l9qvnmDC6qwWGgboSn1Gh1n
 wlqhd6EQAV0oQCZXrHztsiB8GEb17YWnEJGA6zUiwc7ZAV+UJ9AR9cvmpIatzCh8SG
 jHxSnARTuZY8n33273fAwWmojpYJgNJKrJz0xDIftV/3kBb9iiKDYFfzZgoc0dFGYq
 ikfrC98osq2iazgoMCeeV4VfW3soKsVMwu5zVNtOBBjOpv6tfjDUQA5tSWXYRVWLy9
 LbIzz+WEp+W3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-23-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-23-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:56 +0100
Message-ID: <179829401687.3112765.8412299283096319103@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHfUtHvhaCj/5U7L93S7cjSKeq4qcczNSdbqeW+m69GUy1jhaZk5xf8XgQeQp9e+nGMUFZO65puj2aVyPIQ5hJk2mf0Emoy6JViV8KBF+Sx5lTOVrqNc
 Iz3TrFh2Hx1ybcIqL2BDTenXWCBdQkgiUDVEsFEgPsEumsQ8KMPO7Yal8haUaHbWgs5/A1jokIK5qq2twhp3dcRri1O3xiJAvXiED+0AAPnz6Z1c7eScwwOa
 8IeIv/FHeINgt6IFvyEK6oh9fgFrt3bkL8yGprYU3EvZgnMzg0W4jXXVir51XiwA
Subject: Re: [Buildroot] [PATCH v2 22/23] package: read kernel headers from
 LINUX_SRCDIR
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

> +	cp -f $(LINUX_SRCDIR)/include/video/sunxi_disp_ioctl.h $(@D)/

I found ten defconfigs that still read kernel configuration fragments
via $(LINUX_DIR)/arch/. With the fragment list from
stm32f469_disco_sd_defconfig and an override, the first path expanded
under build/linux-custom. The fragment was in the source tree. Changing
the first path as below resolved it and left the board fragment alone.

    $(LINUX_SRCDIR)/arch/arm/configs/dram_0x00000000.config

Could we migrate those configurations with the Linux change? I tested
path resolution, not the boards.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
