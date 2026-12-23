Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3A3606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RCZV3MqX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n0YBNJWP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8138D40BF1;
	Wed, 23 Dec 2026 22:58:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2UbNIR-xUitt; Wed, 23 Dec 2026 22:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 996AB40BEF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066684;
	b=azrHvdOI7P4mYIZ5bAKLKaBxyJuL18aaerWoayEGCeOB1v0Dwm1E0v/6mlFKfxhNv17t
	 G83kIyNH9j0/Yf4Ojpp9EYGBgPMdoOlhtqP+0HXj2NANyFQG/cvcvEMsRJaeiYMLf+b87
	 jyfWSjtHFzhuhzy8W2A7xwvJIcc7DAMRvAnKfOPEbQIMbTezkHCfIPeGnlDlgaYW28SUa
	 EONF0LWHu1leJPX/i1MzgmehHdZ9BegYdLmvG9fQbHnIJdPB2NAJXkNEBVAzaE4Kc9VSL
	 K9N3wqcIbwWjvN/c3O8cPFASp/+hRLm6TfhouO3TSJlvT8e1I5pEprs0HCJ8Q0F/fqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=U+Y7AfYylOQvWWB+aN8HNVTblNV8GQUwUBy76qfQQXU=;
	b=QYabpVczjMnQ3ZWOdAFIokzA0Pw+1c7fBlrEMy886W3aniet30iUWb3E2Cudbi/D/meB
	 fajokvG3SJyNGGVnbWOoOVyJdPu1RwhnO+bPk27J4i9eg8C83FMZ4O7VcP137BYMmryB+
	 URjg0nqf4C5FH8oya6nvMOk5Rl+cfmkC3/IiCONAA0YYawmRiUWZi8Z3X42FPkxq4C6Vj
	 INWf8f9b5YDc4pzvSQ8qE9uWL0T8JMGmMJ1fMDSvwJboX8ykvL86ZRFZ1YH3GpVbMsNJU
	 90KovD6HobtsgmcTuKXv0+U9l3xQNpGvjCngq6Wm9eWdCwEC4KxjQLk71VuLjDd1Fag==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=n0YBNJWP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066684;
	bh=U+Y7AfYylOQvWWB+aN8HNVTblNV8GQUwUBy76qfQQXU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RCZV3MqXI5v5aSe8Q3tQ7HSEJu2KkYbgTDzllv6Y39PczhBmZm2xZQxZ3zexZHCH1
	 PytSkbRb1Qz4hkGrdD4narcNUYyzA2sDEiIfwtPIYopJp2m4ZVDKFWBv2XmxCF3F31
	 39PaVT74j+DAoNN+EGI1Efp0cmG9bP/HIyJpba8PRHOmA72K8UVohJlydeDXv3FH8P
	 Cw9/M3t85yDyFOk8r7HTzjouftc+gB0gDsJZKLp0oj/uycXDu/lhkoORCHQTIkPES2
	 AQst3Vmbw7KlmmFVfBN2AukRwLbn4z8yro+d/3ixTDaQA7Fid9liYrOn1n98GFFWoc
	 w6lDSDC59JpAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 996AB40BEF;
	Wed, 23 Dec 2026 22:58:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 862A52A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6BFDC40BF0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kAWP60u4yJWz for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91AE740BAB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=n0YBNJWP
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91AE740BAB
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:01 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHUxShgLFSE1gVHVxPwac; Wed, 23 Dec 2026 23:58:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066681; bh=zyAsSTaLjmekh6P3ft5B2DafJqWQQ3B5hE4fneEa10I=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=n0YBNJWP4uZQhZ3cJJ3wXp6V6I9cA9Qkb4fEyKgqleJW8gcmTFj9Y7HCVNaohOzoE
 eOQ4gK8LtUwPCNisjWlxRM1D3KEsaYOzdIYEBYNiycMezVZaCuoAl/xxe0LfpWTMz1
 d4fXQzn1bnfcv4X7JjeMqzKunUbiCksA//FfDBA/IvSBjUDZF1QJGABVWeGEeS7Xnq
 T/Md0P2gXe2WeYXHZoRx+ZGVbuyPcZzNKyu+0DfQ4HgyX89flrLe5OsOP+bEg5FHL+
 PDEfEnlyCpTr2+9laIKVICNxyp1ogDMSiii2gei/JFrKtItCEijONIlvYog+JgdTiu
 9atacWSAa520w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <a3ae43bd0fc8e011a707f9b8454063c8d6fd50fc.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <a3ae43bd0fc8e011a707f9b8454063c8d6fd50fc.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806668119.962175.12073448034205174224@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGi5up54q6szGIdyAQx2AccjioRLHn8GHO9e1HdRowWxNuS188ZLmBbr2Clv7IEHypoYnjk0ZwooWuyFLJReHRGfTQYem3TeBYqx3EMjptQS0AIPZ5ll
 ajCdybU2lK6VMucVUxxb1HLwm2RRiYRJa1yUOo8X/6QF2sCXvqwU/geXd9/dsryPO4OQsjL7SxDhA/z5x6i7VqxJNM4AKz8x9CsitcEkHJTdf0UK+CrFepCl
 exoRn1HJ12TRe5nA1Gy7ab4vzRcgFfcRfkJmI+8yUUM=
Subject: Re: [Buildroot] [PATCH 26/29 v2] package/sdcc: add option for the
 z80 port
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

Hi Yann,

> +	  mode, SM83, Rabbit 2000/3000, Rabbit 3000A , Toshiba TLCS-90,
> +	  Zilog eZ80 in Z80 mode, ASCII R800),

With only the Z80 option selected, HOST_SDCC_CONF_OPTS enables z80,
z80n, z180 and ez80_z80, but still disables r2k, r2ka, r3ka and r800.
Could you wire the promised variants to the same option or narrow the
help and commit message to match what is actually enabled?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
