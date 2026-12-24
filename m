Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF279606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PDBU5NJW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CRotO3hc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 986A1606E5;
	Thu, 24 Dec 2026 14:03:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kUH1E6SoVcfe; Thu, 24 Dec 2026 14:03:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BCD18606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121037;
	b=X9qUJhjj+/RY37FUrQtEuhxv2z+uTc/3pEvMYGjNauC/FsVUz2ohvPqeB491D96Bhdjc
	 rYkmawR/HxSKa5CUaIgB5rFGSIDXn+vnbR44X19V2ZKjSniFkfPmXxKZ/x1xoXixi7VPF
	 4bQojJWllAs9dKXJXPgNlUa6/r5BtaOqPNYVFTbo1aC+rRB2fo+aM+n5BMzrflYwgQXA7
	 /4zz6bqzYCn24p46ubxGzJj+fNvuWFK87oHzlLH1GDIMnzQzotoUudlEhUyigTuSmnvq9
	 3XtKLYtlAq3hRJ9x7rzjHIUNP2ZOpEaNpSjVLI6YgG+e8Z22k72AuqM3M/YdiDKEMqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NSIUshhA7ijhrsRbPLUrZX9/Et15pmz7u9agilICnDM=;
	b=lK21CchORbICdy3OS5L/RqsfY6QwPtilYisvaqtICJuZhQX/hFQmDcrpQTcbYtuNKgs3
	 JIm1ZH89ToEsaPPlpnhChF0Pcjb2VcCktQqBWift0YXNb/65Lacgpp2M3MxLMbfkgO2dY
	 QdetOj0t92DT+Xwy7KtqixjuICX4OAYVwftJ3uU2GcEPuCgorOmxwybnbAT289n8hL5kw
	 hHAu7XkEF7UkFxmtcYfF3oUQrWhxpPV3qnIwOEWbWjoTXe+jHddeHdms/7BoYHKH83NVy
	 pg+BoP3rsb5OUtT9QZGEw2Fz1OCLTyUYYM1eGGH58v1bEcdDLgpjT0d2N2qkMzsIu6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CRotO3hc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121037;
	bh=NSIUshhA7ijhrsRbPLUrZX9/Et15pmz7u9agilICnDM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PDBU5NJW0Ch/1iOd5HoSs07L1rPC3Pmf3osUdWxtTkHKohC5CVOKUbU+mnl2sAd9N
	 FC4RSpzFT5DTr/0jowPcNUhLIygh5JHhRnsMhZI7KxsAcSmJFAE4Tum1cXPxeWU6oD
	 DgcpCR35pJAxuGtGji8N17fB5S1ywXq/NCo5Cvi0TXyUQoBIT4DNfUCyfRXUjzxcBL
	 JHHio5pVuIW6CGwrNbAcl9ahDLDl76d0SYgNsk8UW1lTHfepxYrPZwS4sRxVJ1+YOu
	 /YN0Yq8FZ+6sQH70ZJQzI2DV+6m09dnegSgaVvO5AWfdRFeyN1oCqD97sYXJkJjNxP
	 gBLZf48/Yg6Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCD18606EB;
	Thu, 24 Dec 2026 14:03:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F29275
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4C100606EB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hbz4KdTt2UK9 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4FB65606E5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=CRotO3hc
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4FB65606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQ6xQ44uFTWRgjQ6xAqy8; Thu, 24 Dec 2026 15:03:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121030; bh=C9EpOl+YJzEZtKn6jipHVV1ln9Me7KvL/DLEVEV6o1Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CRotO3hcn44zTELlQ8ObV2S7/B2rT5AYYjmA+O2Yz3Ra97sx66IESgIt8ei2y+MyP
 rjm3aK2loZ3NXTj4ws5qSB/GFV/WBh5J5zi4umdVJ0f7G6yCyn3JQAkzQURdM8/cBh
 LBwdB73S8rDDpll9HZU0WftYfDIJ7pYrSH1A6QrWFAM212PgG/0aq/hEDcDL8bjsBf
 52iR32lpFaeykfPGZMXmYIgUg+1wMff0YLixf78Z9SLhESesc51YIAvIj3YgDNFrQY
 U8cJw+RJJNbLaU+/ihIKgWmCuEC+olsC3f8a11VQJcYFt9QUYkBRc0qhilqcG9mEWD
 H/WGIhop/QK6g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Brandon Maier <brandon.maier@collins.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240827-package-dirclean-rdep-v1-2-d5e4f79a4241@collins.com>
References: <20240827-package-dirclean-rdep-v1-0-d5e4f79a4241@collins.com>
 <20240827-package-dirclean-rdep-v1-2-d5e4f79a4241@collins.com>
Message-ID: <179812103087.3799525.7165327665320906800@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:03:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHUulaS9CvpsIrcZApt/S/v6hF79vbl65x5iDkQYexywvye4BECYe/6NFE+wgi4jgulUf9KEK7kP8KkfkVnfkUMN2qrwWO7h2NBX46Atm49DqqMjACLa
 1/lL0pMxxwD7LLGRS7cGvCF0Pup8p/NgEGmz/OthXd/IHv3+Yd6cDoZY7stfIjw9giPeotx5VNsoRXWyQEdECtTeENbfVVOmAhQ+5Lt19T+KFrLhdBG2eQAk
 hG/WK1wuKDo7l5cciBr2Wa1+dvoXbsx3XI0x2byrfTg=
Subject: Re: [Buildroot] [PATCH 2/2] Makefile: document
 <pkg>-dirclean-rdepends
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brandon,

> +	@echo '  <pkg>-dirclean-rdepends'
> +	@echo '                         - Remove build directory of <pkg> and <pkg>'\''s'
> +	@echo '                           reverse dependencies'

I checked make help with both patches applied. The possessive apostrophe
renders correctly and the continuation lines align with the other
targets.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
