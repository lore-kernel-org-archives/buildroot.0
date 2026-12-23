Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7329606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OW/b88N/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RQib+Gak
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C24B640C70;
	Wed, 23 Dec 2026 23:00:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4a-X7Sm3Xsgz; Wed, 23 Dec 2026 23:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DD59340C82
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066845;
	b=Q3KrdRi//DO8WOsDMp/gKe5D2r8F4EYKP5VdDkXc+HN29B5v01tOYn0plenOalDJNk1q
	 Ef54usMPePaNpmr7l7ZNp1BtAX2FflzX/jiXKgIOqTmmNm6K/P8BgQcupXjGv4sUcNMwy
	 gBlQVZEnhgdCle9/NTm/7boBhJ3kMC50MIIRQA/nj/XMRptmDD9QHv52QYk+jPtmmrZU9
	 d47yCXOcmTVSzCG7+tAYBVFlFac7PmqxpXSEZBu04O+bsd/koUfVGYrN1ZgkJl9PxuaBz
	 26vqeDUjqsbWZzFbqYt5pBAvV9FcAwQpOIvrtsBFAA8aggnVAzqpS2tEPF42iLvrnJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8NMcPQsf/ZIPqggw3feCLrnd5uFvVnXxHF/CsUoX0VA=;
	b=monIBC52aNdbY91CMl9LQCMjVFWsr/VXT4cGtdc84x7C/6V57qcKEc11wlRiKOoo/upN
	 Xt5xjMPMe5L9uxikPaxv8TxYSo4EvrqxP8OSfc7RnZz602JLiAvb00fjRx2yy5UkjUeAf
	 wzd7T+HCFCa0z6EcOYXeGCPHQRowimtUHZbxb6NQh9VIO3lXqHn5RXZR+w/Icog/YdO+H
	 ddalyuNqnL1glnVJ2dMILc7CZ7gfUvU8Iss0M+rTvHdca84lCqf7dsVCHTuuKrfI2N55D
	 VQaKqk0u6XZzB4uJAbKI3+oZA8/t7Sv06yHmrsJ4F9wBcFWuziNrZdW3HOIkfe03Xcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066844;
	bh=8NMcPQsf/ZIPqggw3feCLrnd5uFvVnXxHF/CsUoX0VA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OW/b88N/4CkISjC4ta8+3srDPskt7TOHcZy7G+cubexvlU6RaJ0tRu1JYmKz/4Xfx
	 YtXddnJHaO9js9Kfi0Nj6043rupiC60IsVr8SRaxqA6+Yg7lYwHIFHqAUuX7iBrj+0
	 5RLUNNhTwLxQPD23rK68DtjEfvJcpQWfj/fM2dlaN3lnIfTm31Se+D8Llw/8622X9w
	 rpCUTmyFM89P3Uov/JgvBUyAn1XRubVn3lgS4Xpb8dilS7EZqNsvjupyDarUMCDjGZ
	 T3UndXeV/mFlGWvMz+FDsnJVYpX2D4042ifJsoON8EQfNRumlhaxNl43GJ26WhJEkd
	 1US4pCiVesObg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD59340C82;
	Wed, 23 Dec 2026 23:00:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 341FF6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 19E01810EA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W50om_pOYQzO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A90381097
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.162
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.162;
 helo=smtpcmd14162.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RQib+Gak
Received: from smtpcmd14162.aruba.it (smtpcmd14162.aruba.it [62.149.156.162])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A90381097
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:40 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVK3xSigJFSE1gVK3xPxBd; Thu, 24 Dec 2026 00:00:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066839; bh=9FBwdyL0eZIyAECeqnpSHRk3S1JQLHJ+rj0FtfQYp2A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RQib+GakQ0bViQl7Q7E9mQJXTCg1VjemOsQ2yENQqGVWB8dAFzTNEDjYuIrlfMD3v
 mHjJSGXeoBzZc7gpWwCQQB4KCaxBV5op3G0/CXyc5XZmxHOgJd620nzmo9FPp4G4b9
 KrXoGDiFV0B87jqnF/BsSWtTqb+mtudBEae4BJdmYAYN6S81is3bfGFvH4OunLzjmN
 naA4abMqWMMJplv3hUJ0WCbnRNBduEKWNpa5uVGJLsYF1HNUMBqL40lK2VNbLDJYhP
 JXe5jNKbb+N8kPKC4Da7HIfVqNrWEXewwin0wtVkD+iQE3i7X+DeACnmKaaAWCeODn
 SCk65FQkapw+A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250910203826.41407-2-vjardin@free.fr>
References: <20250910203826.41407-1-vjardin@free.fr>
 <20250910203826.41407-2-vjardin@free.fr>
Message-ID: <179806683983.1224430.17355863834158380422@benettiengineering.com>
Date: Thu, 24 Dec 2026 00:00:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD3zeoRXQseQJI6aaOPMHUTUFfZDUTQFHYzqmjSDv+9M7uQecuW6iYbX6/2zfjTNrAvfNo2LVS8v6LjD+VVRVuQ73hBfIlo59zfQon1Jr26U46CVokyj
 NMcguwDPrn/29ww6C98Jbm1p7RVLyMz74GvGDgiIjBnDj4nG+A8I5udITxe1IcJy+idqppmt4rfq93ZGzx89jnk6QNyBKZ7+mlqWbqWDAz6t/iH50WXXh0Tr
 3KdXGcVJo+n3NV9Jnif8nlS6+/EhV6SXlcRYpJfLNCg=
Subject: Re: [Buildroot] [PATCH v4 1/2] board/lx2160acex7: new platform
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

Hi Vincent,

> +BR2_KERNEL_HEADERS_6_16=y

On master, solidrun_lx2160acex7_defconfig sets BR2_LEGACY=y. Even
host-qoriq-rcw then stops at Makefile.legacy:9. Please update the kernel
and header selection together. After locally switching to headers from
the selected kernel, I could build the RCW with 2/2 and got a 3756-byte
PBL.bin. I did not boot the board. Please also address the genimage.cfg
warnings from utils/check-package.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
