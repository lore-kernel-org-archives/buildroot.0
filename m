Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D003606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 10:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CF9w2+j/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C9FC60639;
	Thu, 31 Dec 2026 10:39:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nPNQHpc2Uxek; Thu, 31 Dec 2026 10:39:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3595260663
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798713582;
	b=bl2wG+7hO3Wg2A9AA2OuxPnAkdSTFs6q3NPExRsiZuTR6xCpzZXrAORzA3NYKrRTsbEE
	 xnGfcImkapIaKyt+5QJrqdibB3rrmurg/QunHfsDNA7x+QfwHJ+4mVvaI5PoZTqHM23XY
	 sup5Y6eAFxVsveXtoTRQmyKZEhMYLGsddQnA2wBb/J2HqTWTE0XY1vMMgRlw2wo2G95mu
	 auqdUaPfMEaO6POFW9AMLbeyofPGXfm2K5U+mIZKs1xO1KreYquoD97G21l3zH/n7VVxa
	 70cKDWxZtOszYlWKBEKiSJiY6VXMzdI1i9KqOOlp4jBliAiRjPBOeh0x6wx3aXg5EAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798713582;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=26TPM+kCnOok7crwev+k+Q/TGJOT2X/ikvoGlN5irHg=;
	b=reSwlzLjtE0fChF+w449DjdO3gXgKppgeuKdECCXh/jQJcE7W/gcQ+UsZkz2sI4rCadQ
	 dL2E2L7pNFCqwH2yV6wDPJBI3VRjpCqJyQ6pnhMZd5VXR2tgQIA2+EH6IPU1bqnpZZJAm
	 wHV3KKn0nKp4M1SoNJ7KGevkppeqqlRl/cKIiTz8fIejuc2H5jJRO73XAkoHO1AQJNmRA
	 lWRJbfawbBRyQ08Nzk/xDsAkCef3MJXkCIG+EsYY6CpcZkXTGnZOL2N4ck3LHvlxuceP/
	 RScQUGynfPZzUwLdjSkCB4tmIWxIkyZ2nJKprLe4TP5kwcvs0qlqWrvblgDNloevUGw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798713582;
	bh=26TPM+kCnOok7crwev+k+Q/TGJOT2X/ikvoGlN5irHg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CF9w2+j/hqY6Hr1mjWLOsqUWOZHTm6j/jVIX4RlrHncVre21J7un58LINaeYj/AjB
	 geGlyvxkLKoJrTvl3m6tO1dNW7Mv79CKLjiPO9R24nw2+HjwvHFasqw+G0WKKLjTnK
	 ec4IkAk7MNXUOpLQaqI8Ql253GHNdQjdr/x0z3uXL6VVLpC4blJ5HB1x8tE+lUaESg
	 HcOrXnoC6g47DGCt10Z7C9oJbzaJfUvPlnMtEF/BkIDh61bOKuqCVlUorjACNhQ9zW
	 +tovgdybgemyPGqHJaTjhl8gd/xFpgX9h2oprVTwamoWhbPe9QDzkFkJL7rdsDgKfD
	 SN81xvot8G62Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3595260663;
	Thu, 31 Dec 2026 10:39:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F142943
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:39:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E2B054019B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:39:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oBBqUgj1COSq for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 10:39:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D69C340149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D69C340149
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 10:39:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 4A9C2780504;
 Thu, 31 Dec 2026 11:39:36 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 11:39:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 11:39:36 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231082352.1181326-1-bernd@kuhls.net>
References: <20261231082352.1181326-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <0caed49d70f0f86289c700ee8bd858c4@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/5] package/kodi-inputstream-adaptive: bump
 version to 22.3.25-Piers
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	TVD_SPACE_RATIO autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 09:23, Bernd Kuhls wrote:
> https://github.com/xbmc/inputstream.adaptive/releases/tag/22.3.25-Piers
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
