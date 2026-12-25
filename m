Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BEC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 11:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UcEmuThx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4C4A80E81;
	Fri, 25 Dec 2026 11:50:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhLE0PJQkV6e; Fri, 25 Dec 2026 11:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E2B4080E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798199445;
	b=n/kM9INuR07qi968npkNtjMLTjIjNLRqSFEF/IfcInhSlTQNiDJwBe4jFaxs8dREr8Xj
	 LGH+NOnw8m9d2GWhDrIkW/eHDXrJ83PdH/85d4Krpp7Hh/aL/4VWKiFap0HmDwyNBjLiM
	 +qkA4yCkspukaCOE/QfLwvz9FYeTIOPhbgMiwJR8rTqz8c83yp0WOaZgrk9pLOc/emCdy
	 biHhzhPQPPVsdY2r0TlJ/lMz9NYRh0Tr2tSgR6M/4lRDUWkYmOSTC9WfeOya9IFiRc16d
	 lcSxFAH18terATyEbdW+x3hRqIroboNUW+NFXYoJx0yVLCTh4IKUZfzR6R9uGzFEN4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=nYKNJ3YJ6/vcft8qF5FfWfj0rDPRRsGe80D8Syjypo4=;
	b=iumvUBEb41Aen4I3GJC+gyye1+u3DzbebF9hJYt5TiytFSI09rnQb59zPzwaCLeK7sTK
	 x5HFO9VHgOG/3JTuC1grT6r/8FuBAXvqDm+4b2yQLWgc/KS1Mn6rXe1UaaPeRJFTcXMOn
	 QuDn/hb2D4LHGz9K6x3Tb1foImegQ198lS7XA/1Kic9lI2lGEnFMYV9YG7EExtWHv9GZd
	 ackcDxipD+AJyeJXNqH3IbS6J3SC8SLBL3GJYynK2yaIbJ2Ehc6itkJu8BjTF3yRyAcJw
	 d9tgGUQ+CFjwhwqdlF59q1q1VBfbm26LBy2S+04BzisTzBT2TUafhdMqEMdDm0Jfzsw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798199445;
	bh=nYKNJ3YJ6/vcft8qF5FfWfj0rDPRRsGe80D8Syjypo4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UcEmuThxPQOEeOVriDDazNks/O4rGMAxPBAPoqpXUE7iCHj+A+8PBzZ4FFpMvbjCm
	 F4o8aCrIVtvU4m1J8Exy6+00qa4dQiqP+bgt3gJP/l9NnNkQV6t5yTi9ceBTdsj/1C
	 1dty+98SDpa30EoAxTTxle5L5LajMrJiiedFe6bhyqgzJ+aNDYqFPjs92NoOjF1cju
	 c08UyElX+c7tjbBaJgvZrmEUUiCHS6kutu/4ZzYdMO/a87BsAtMgshbkEGL++BOgQX
	 lTdazGLvb5vD0sv428wZWk5qjYqMZG958A4E+zra7ZK9jh/taGF5Q5h0d2pMvW/M12
	 zhHzAliAgqvxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E2B4080E1C;
	Fri, 25 Dec 2026 11:50:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22FFF1A6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:50:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0877680E1C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:50:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rAIQ5IwM6EjW for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 11:50:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 727B780DE6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 727B780DE6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 11:50:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 82CA919F57E;
 Fri, 25 Dec 2026 12:50:36 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Fri, 25 Dec 2026 12:50:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 12:50:36 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org
In-Reply-To: <SY8P300MB00418F9538BE0C2459FD6098B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
References: <SY8P300MB00410BE792418F9833941B43B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
 <SY8P300MB00418F9538BE0C2459FD6098B526A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
User-Agent: Webmail Free/1.6.22
Message-ID: <299ace6602d40958bd8f32ea11a314d8@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 01/10] package/gstreamer1/gstreamer1:
 security bump to version 1.28.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/12/2026 18:11, Fengwei Tan wrote:
> Fixes the following vulnerability:
> 
> - CVE-2026-145199 / GStreamer-SA-2026-0112
> 
> For more details, see:
> https://gstreamer.freedesktop.org/releases/1.28/index.html#1.28.10
> https://gstreamer.freedesktop.org/security/
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
