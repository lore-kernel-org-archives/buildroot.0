Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2B0606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WHzsf2/t
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 413938101A;
	Tue,  8 Dec 2026 20:52:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7z6_k2h6EZSS; Tue,  8 Dec 2026 20:52:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5C80581036
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796763163;
	b=AoAAcdCX45mDwNNUArT/8ta7gqzB7jsahVJ9rbgsCBs9GslFzTgwpwnnzX1OF5Hm0675
	 b+ifRJ5lxhalyB1C2y5h1KYgiFz78hL9YG8fRDCGNku24enay6cYvFXzIcO5CBF81osYq
	 JFP++aJIy0TbJRh2QlKF1nZCAqv7qUmf7PjULtccO2ECh7fm04tWDlGyf8EOkFZ1oUkcT
	 T9W9vfSIbkwKOzO7yDFQhena6lFOUN2FULGm45UbXnSjVEQ3ayNd3Cv3tBZLHQF1BTfbW
	 fLzBrcp2lbt1IVsIVecIj29HHM2n4IxwfP2ZxvcoqKXm28gzy+8SuEDTW/haB67mo1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796763163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=up82zdYAeqk8l9lsSdLx8JM3n0l0daCrfhQCN5fi9m4=;
	b=jVdRQfuSsvs4B7+5i7x4Y+DVYZHWTHU1xqPZnqGerxiFejICqV1wRGm5/0tYpFLCV3yj
	 bqHbL2SPYOdjPB+c5LLe+9zWxlDRxZa1A11ojIoN2Rn779NGf9T/DMgngzRZ7VAv0IcAo
	 icT5TXvFOKcmpLPcSmZvvna+Axi0CTEhduu8gCuHyXzlYnF2uXnJ/BKgxt6QQLVWMEpZg
	 NXv7DL8Czg3Y9OVTXE6DnHmfl0q5YqN2VBFXIAXcrxf5JDZDs0XfWC0kjWIPfw3CbAH6x
	 Btp3N8miXT3/624r2/MzzsB3vOImc7bauo3PRsXSWpp0rZcOTaBlkB5p560FppqqyCw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796763163;
	bh=up82zdYAeqk8l9lsSdLx8JM3n0l0daCrfhQCN5fi9m4=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WHzsf2/toeucAfz1OjPPui5QAFVq4ggiGHudpIp9khhT0D7sFH/h5USoKI3hF2Hyd
	 q+36g9xnkCVtSsmAK5nKgrfbDBLpF4dgLl9ujK1lSLm/B8LjPAHSoEQyA6qhe1Oy9E
	 9LtyJaNOwTcScCPSRl2Xn3mwAxKv48WGJYIeQm9Ti2rWic8JvZg6OzBNvs4eOUFNlu
	 lxaG1dXbUvg1xXEoTnSB3MY1xJWulZSm+Zg8460PWim/MtZ9EKoJ/VYYrGAQ7wJFO4
	 cg9Ab2rpGFnXmonHr1q+U7y/Lu7Kt58/aZqA5XZdd6Mi1mq105vN5elETd2jox+3t1
	 kh9jPYL+e7Dqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C80581036;
	Tue,  8 Dec 2026 20:52:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A482518CE
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:52:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8A72A400B3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:52:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qRLusx6YGfcf for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:52:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 67F9C4005E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 67F9C4005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:52:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id F0E285FFB4;
 Tue,  8 Dec 2026 21:52:36 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 08 Dec 2026 21:52:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:52:36 +0100
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261207105244.21986-1-dario.binacchi@amarulasolutions.com>
References: <20261207105244.21986-1-dario.binacchi@amarulasolutions.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a0b3993055bd523e49ddcb3f4d1d3068@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/cmocka: bump to version 2.0.4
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 11:52, Dario Binacchi wrote:
> Changelog:
> https://gitlab.com/cmocka/cmocka/-/blob/cmocka-2.0.4/CHANGELOG.md
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
