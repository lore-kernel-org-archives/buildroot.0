Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4B7606A321
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UhRhsLdX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GdCKH2vo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0652180F72;
	Sat, 26 Dec 2026 14:07:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9PQmSWD0slfY; Sat, 26 Dec 2026 14:07:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4610280C80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294046;
	b=XVwaWGeREIKD2EF3rv3I1IX3Q/N4sS46TW9OGgTfE7ilN5GgvrL3nI1ZqGpsUSPKG+lR
	 pPWnQXjft+7m52lBTuhYIJeWVSSt818pzdPIQ8NCSGs2NYMODw6hTz7c0RrJjckDDy1tF
	 w4HW22IPeNNRL8Vv0Dq5WfdEFY0DWP1pnb6++m71twZS137tntagz8/kWz5ZZBlO3Ad2i
	 h7MbJf9LjmOOukG0mZ4Q0Q6sTBx/0yefW2eoSFDYJc88Fg8/wfBZhkeMG0UcVIVTAam1C
	 zNvDHL6QeU5z15wU5lznnPgPobsgecuyy4/ccCUHgkX8CuDLDT7GzpmPYStSo4Oq6Kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7FKohsAAa5IT+dHg8y+G2gyUbHXD3PZw4EVncegUz80=;
	b=BEcMEO5cJ5K9UH+qooRl0sMvmEAk4EarnWBsLsQVmAH5nYW9QanqtsaqJHVzzdCU3jTG
	 /zyj9ZyxmNdX3pM3TdLPS4D956mE1e1s9cl0ffpeoX1w/vjDeqci3P5wvS4ZcROlTs5w6
	 cBPjcSpSSTN7GOlB1oj03TtRdySnMG+aMtT8Au7f/2Ygmh80VZNCNX5ecXQXzpLDkl9kL
	 BW/s18/eY72uxx37Gp9A+k1pbt6B3I+W6MUwLBTNQ02vggs0UjzMsj8VzUPDT4a74IMz4
	 OcMHvjeQbsKJlCKanJly8KvdrKU0IUmrQKdZUI8Uzuh/cacLw9pOW3y1pT+vAE/a0LQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294046;
	bh=7FKohsAAa5IT+dHg8y+G2gyUbHXD3PZw4EVncegUz80=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UhRhsLdXAEDrMDd71tI9uL9zJ2eTCRIdtB7BkI9pcuBByWLz6SMkJ0c/slFJIrd6k
	 gJKEeMQ50A1nbqUB25+5qLjkhLiSfExQAGEH5xxdJn+T5waS57GfWnjx7OvxznW7dx
	 ekpSSAIZvZFJWMy5PXJAYWnFcxeg+u7aAtIxGxT+yvFhm4XnDXZc5tJbJLera7aEyY
	 mfUfQ0dMT/jjibI7YVxU66ZX1zB0bljTjyPDga1FJDk0LnwtLlkAHfRl0+cN+l2QZB
	 g78ngQ5sLMOxju0uTOh2cjpvJRwx6pAq1OYFWnHG+/SjUZYMZwUleRrWuF92tS6ifW
	 wvx8OtiYWImzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4610280C80;
	Sat, 26 Dec 2026 14:07:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2F01F2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 151FA400E3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ktJy8a658cvz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3928540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=GdCKH2vo
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3928540082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQYx7X9Gct6mhSQaxIJhA; Sat, 26 Dec 2026 15:07:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294040; bh=R4U1gtc0QQvDXKRxjkz4BcAubLtD28yh11pE9nZywrk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=GdCKH2voiyzsXKxIJmzfjU6MnPV+e8YnJ4Q1eKANBTzihQ1aAZtlCFzshbn0flhWQ
 pFp2t33nlLq4DJytgDaBwAgrNzUWip0pydaNLGF3GLK0KRxnGHvvbZKmIc1Bg92xcx
 36JUalAeef8TNTvZsaPujRSV0pLAvAN4j/UX3EcKMqNt8b7KSJFpneIYjIJFomPU3K
 VXEIuI2XKE1lkJhdLtam14UDE4fFntjqlcxanSvLmqDJWLNWNxa9LdVmC2hM6fxRQp
 iUkBS+wyPg7B5Q42HBXI2sLH2mJ8KMYXSF3Ai6kwQvPKeATDbodjDDvFtvzrX7ht4Z
 33VNXFyZTS3oA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, pieterjanca@gmail.com
In-Reply-To: <20261029213538.690273-1-yegorslists@googlemail.com>
References: <20261029213538.690273-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:07:20 +0100
Message-ID: <179829404079.3112765.4616919586144818187@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHCricgZnsZjZ3vqpQCxJx9qkFxrL1DeESefimdTRkqE3dRZLfbajvFBKww7S1505Aff7MHoPH5AQ/9RhhuyQESkiIfHKLKHMMZh/kPASBS81iJIn33j
 gP32rotjvL+hF1Vfm3dEB3id8X5x4vyEe4CjfKlGj6wFj8FoUsXCKXGD4DgWfxgYHpXv0/fhmwQ+FJCmBZlizlE09fKbq4aNFV7QX+JvcMOhsCn3H2sooeKu
 Z6ETjZKCpi5XGmm9l9ckKNGgnP86BP/YXHmgalyDL7sE2i2lfSwSvM5aVbVtV9na/8So/3h7hb7RDzGEH3MCFA==
Subject: Re: [Buildroot] [PATCH] package/mraa: remove package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +config BR2_PACKAGE_MRAA

The old architecture check also allowed ARM, AArch64 and MIPS. Is there
evidence that the remaining users were limited to Galileo and Edison? I
tested the migration on x86-64. The legacy check catches a saved MRAA
selection, and a clean configuration builds the skeleton. I haven't
tested any boards.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
