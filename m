Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934C7606A322
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 20:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ggf4hL5u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D65250224;
	Wed,  2 Dec 2026 20:50:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iRsnzk2B7pDw; Wed,  2 Dec 2026 20:50:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7560E50AE8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244615;
	b=Z0LZbg5BKp5h96ulO29OAJdg1FMqaCkUY5Uskq1xEApA3CHejWLBoNGZ7Y4e3hFBXQsn
	 FR1VxbjePuGP9D9joSQmbNuzE587Zdkwvp7pD22vUEhYLCNpgUOI+8rM7yDiLt04BQkC7
	 qUBwt1walAeOVGYjfteHsanS10PCUjWobszJHx4f+SG1uUgrXGHJobNGGhKWVOwlmIOFk
	 5nESODxOXU9F5lcuiji9aVFESJN54jxnW3kVszcXDq/cIcWxnP8uLSHwJwxbikxkDFqk0
	 1BaKZaPOHAhV8Rl2PDYZZruTHOGAHZ6zmnncoGLP/PuSRLYEiy7AtXq5SU03a9YJU1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8CRcKFp/E80tUXIujn8/pzgHSYAu/xPz2tn0zmmzF5Q=;
	b=htlkM93JSYf+nzz5LonLEHZLG1VZgt4dDxNYF3uDsqsot/bbcFPdLCYc5BwhQwW8mOkI
	 9CdTfMJuWk6XAEOU5TaEv8Jt/XkOhN1p/vvzDGVidF3fRuo4kAZ1V3Oko83a1i82VGShD
	 xgi3AcgnBHB2EZOoc5QMXd1YSvLrNFpUPa5DvTez+KUTCgrKmKu+aYiygmW3T+/VGrhhR
	 4G+kzVEvSMSVqv/x41F905zleHNDHFK/9E8+ZcWmeJkoke6L/+rWFts+n9pD1cLmXLW74
	 n61umh895vJb0CwXw6OMb56mrWRHa/oJvGScIcLcOjeNwEeMZEHwkb9JE5gPY4yI0Wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796244615;
	bh=8CRcKFp/E80tUXIujn8/pzgHSYAu/xPz2tn0zmmzF5Q=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ggf4hL5uQVrR2UXbHGwbjwods5XiF0HbmrNZsK7O96DNJ0SYVOo9NweOnDpEJDKYi
	 epzADb6Bh0IXLiB5f6EBZH7MSO6huIbcfC02a/JAxicJfPuzBbbYBjpr4DtoCGwRAT
	 vr+BFxQqYrv8FkERyRFPl52AILdtt19FmeuzweYB9ak4fP7CXBSedA3iEBvSuO+jmB
	 Z1S+V/r03lEtErs+Ki29YqUyhB1UtdnRAnwG47DbcH6reE5EtQ+aH8/J+xvpTkg/jB
	 +CIJPs4m2/hP0tRa2CppQgKuQ7V6fr8Xkm1xuEapCyMPtz7TziMhyxy+ndaNK6CRVH
	 +2deSh+CD3SqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7560E50AE8;
	Wed,  2 Dec 2026 20:50:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9CF7B39B
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:50:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 81F9E87412
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zy_OhyFd9H-H for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 20:50:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 80D2E86A63
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 80D2E86A63
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:50:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id D799C19F574;
 Wed,  2 Dec 2026 21:50:07 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 02 Dec 2026 21:50:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 21:50:07 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org, Vadim Kochan <vadim4j@gmail.com>
In-Reply-To: <20261201173418.2861664-1-maxime@leroys.fr>
References: <20261201173418.2861664-1-maxime@leroys.fr>
User-Agent: Webmail Free/1.6.22
Message-ID: <b971cfff5d40a1c19fe3eb669e40530c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/frr: bump version to 10.7.1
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

On 01/12/2026 18:34, Maxime Leroy wrote:
> For change log, see:
> https://github.com/FRRouting/frr/releases/tag/frr-10.7.1
> 
> Signed-off-by: Maxime Leroy <maxime@leroys.fr>

Applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
