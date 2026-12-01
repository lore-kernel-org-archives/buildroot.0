Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4575F606A322
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BGXhpXph
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20FAD80A84;
	Tue,  1 Dec 2026 22:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u1KHJI8TS2Hm; Tue,  1 Dec 2026 22:28:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5803C80ADC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164102;
	b=kw01VW8z/wmaoCb/cdsFLcpfascX8V8UlPDET0jo1YWq85a05Btnhe7Hk03hhn0yKehu
	 mEk1uqNqCUVyobaM+ZiNazoqW7IBuL6BCjb5+E4Z1VvZiDDF9DHCRt1UHIXu+7rOr2F3P
	 aDHQftdLVEQsOGHe007GyFNRqq/a2n/yvGONtqLvVJKpxfS7Qs24vvSYXI3O224OUa7Pc
	 jqu1aZdinCUU9epUiuNl5oYJMSBW/KC3o1MB7VzhfUAnE9QMJ/sTyv//Xr+kaq2LUz50e
	 H3Kg/X1vmH8aISGO9oxbJoOFSXrVSWdHYZpTQadJ7mNTMAkYPz/pE7OdByS6Tk2ZBSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=mI7Qbhal6cTJITwbhXZF5SaSWZeC6l3Puns8+uq4Gr8=;
	b=bxG4sp5OOgmnHShsvg4bTkYfkDkFG3xTl8RdszlI5WV1v8+pzPw7ewJdDeJ03wcOh6UV
	 dHAJREldq15S7suf/T22F6+ZpoeDm/27/gATAufDavmgzvf/ngtTnX/yKfPtdz/dvYN4U
	 wYigaSKKC+fI/+IL0Ti2IXrVMdJ/Z2CqZHqI1xD6pq2sJzXKFlAQFURUfEgnoTBAfS3rI
	 cMlmtLTao1eEAWfG+LxyNApdn9SXLYNUax5i1EVnzEDZe/I7wh6qDiirpb8tvZDjsvI4U
	 7LiiUbY/5fiumJdu1romU+mAgRfdGwXQj/p39gnjTvGipMG+4cDZCl6ifFcB06T4+RA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164102;
	bh=mI7Qbhal6cTJITwbhXZF5SaSWZeC6l3Puns8+uq4Gr8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BGXhpXph0XHahmxrZuPdIqArV43VoT1LJFSNJqQpFJBxz7+s6bb23lq56Dwy40nkU
	 USsxhNprPbcO555SewQovfKv2Rn12IYwTVRieKXU/GOXLgnFu0GzGJkQ3R2T6yUmHD
	 D+17ktTKqduxvgM1JERxSjap8ZeCmhP5GFEW/ikqJDdbRexd+kJJnf8zr84CTjifcS
	 G1tPs2Rb0UFo7wzsfcTUXMD30n7v0ytB75Ni4OG+WVTYwkI8JY06Czk0S7qSN15lnG
	 ZNeaqPaNC+CCSCyTrUGHbKHJNPf6wYIutsEUPiSpGk7zBjQEA4xkJ+EHfYcTriVOzp
	 b5n57hiKfRHLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5803C80ADC;
	Tue,  1 Dec 2026 22:28:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 70C7B2E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 56E6E80ADC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYsYIlbzmsyi for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:28:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7527D80A84
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7527D80A84
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:28:19 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 3CCBE78034E;
 Tue,  1 Dec 2026 23:28:16 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:28:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:28:16 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201020116.1873731-31-james.hilliard1@gmail.com>
References: <20261201020116.1873731-31-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d9dee7eac377389c8b278048d375e1be@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-mdit-py-plugins: security
 bump to version 0.7.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 02:59, James Hilliard wrote:
> Fix regular expression denial of service in the texmath and admon
> plugins.
> 
> https://github.com/executablebooks/mdit-py-plugins/pull/148
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
