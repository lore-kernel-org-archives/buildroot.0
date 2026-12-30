Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FF0606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EfOW4Ncn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BE29808AE;
	Wed, 30 Dec 2026 09:31:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RAcdXsjvWX9E; Wed, 30 Dec 2026 09:31:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6BC2A80807
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798623098;
	b=mRmgzvozunxVNOX/Z9AL3XJTH6Kz5kkiIdLEqxcp1kXj6AyxfMqiZ6ts63SUyACAchXU
	 tTWoV/Q99h/lOkVEukjdnzBRRYyIDNlXLJlGk4AUb6uvmmUrkoMBvOmS8qOk/lP3UQgPB
	 ypL24R/oHp66TKUuYVZ7SQkbdx0LuXsFBYMrj+Uo9UK6kuTWzXWdKxch0FjtOlSuYjpmF
	 xOjFxZO0Tld3ZeJDOENLexEe2LLytjS5TOH5iH278WOb6rWVYEzv1lWWjCQWGVfxCcQi4
	 EVY6eRdOTJoznAb7Ft6PfecFGDsAPzSveu7IirtNv/XEfWlRPbONrfKZmdiKg8KTsxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798623098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=J2eJzQOJySq7UbNL7eaGpfFljMdV6QJoD9yAkecHvYs=;
	b=l8UlCNbRLUlBIWo8FZLVOdXZ6GO6ywvynaVIduuIj0+BKffJgG4N8cM2sMgeHamsNPa/
	 fto7o6m1dJqO8+bryyZTeUllk0cjtikCQmuGiMAtouniOOjc/BrguNy/O9zW+WchotvON
	 dPQguOefyFal6VpPXHEIz1kQUOhBng18UiQrTHP8VbPNoirdOXTtpieZy2TdT2sbFGDmM
	 gxM8VdieGpcxZsUHfoo8arqdDiEBN6yyEK1A3AqzTf15u8sPckb+3tK5C3PzOa6ZC1VLF
	 2OIIzNZmWqbDtPL8r67peBe0x5Zb+nFH4kMnxwNOtCL65uXv6VHU8wttYldmpn0TB7g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798623098;
	bh=J2eJzQOJySq7UbNL7eaGpfFljMdV6QJoD9yAkecHvYs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=EfOW4Ncnb58oNoTULbUFxz02VT7tPE6D1xoHswceKRVVYg1pJGpDPoVkRlscsjN8/
	 nM2mqPFLFdoDqmznSRx1Mo9yYrgGL3d+cAVimfQgpuV5hfRHHUe4xC+Fv6bHqdCO8I
	 5oYI47W3e3q5wOoxm3xs2iCb1OKqXA4p0oYezjrOkxMrizYmjrIqzhIvWKHlqTFqtx
	 g/aDRhOcn71NALw0C2J6nvwpqUBI2Hg+Czpe4J5/j58e+pr9KAYsv2Pe/VsoIMYag1
	 xH+c1YR7YikKwxhylhNCBQ6Gy4Rb/L4uqzrfaRTP1/4lR5hJKGo1cBGElLeX80oaVT
	 Vmusp0fmKbAmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BC2A80807;
	Wed, 30 Dec 2026 09:31:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 034C0D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 00E4D80772
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b5twKe_JrUsE for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F0D7B805ED
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F0D7B805ED
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:31:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3708AC21C04;
 Wed, 30 Dec 2026 09:31:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D08A7604C9;
 Wed, 30 Dec 2026 09:31:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2154D11550051; Wed, 30 Dec 2026 10:31:29 +0100 (CET)
Date: Wed, 30 Dec 2026 10:31:28 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azTPUtFpTuk8nn-o@windsurf>
References: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
 <azP7J7NWkNa0hTdA@windsurf>
 <20261229201247.1630486-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229201247.1630486-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v8 0/6] package/python-pyside6: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: dylan.bespalko@gmail.com, james.hilliard1@gmail.com,
 roykollensvendsen@gmail.com, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 09:12:47PM +0100, Angelo Compagnucci wrote:

> Thanks! I checked master, with your follow-up commit, and the resolution
> is correct.

Great, thanks for checking!

> One more patch is needed for matplotlib to actually work:
> "package/python-cppy: fix build without host-python-wheel". Without it,
> host-python-cppy does not build, so python-kiwisolver and
> python-matplotlib do not build either, and the new matplotlib tests fail:
> 
> https://patchwork.buildroot.org/project/buildroot/patch/20261229110800.2860196-1-angelo.compagnucci@gmail.com/

I've just merged this patch now.

Thanks a lot!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
