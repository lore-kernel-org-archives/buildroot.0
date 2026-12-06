Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4159E606A696
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 20:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h2aNNp4/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1367580D2C;
	Sun,  6 Dec 2026 20:24:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GYLQKfZVS3iB; Sun,  6 Dec 2026 20:24:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 493EA80C67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796588679;
	b=B38BRVPfV3TVBIWmRah8AC/bcftYtRXJhXftmIXjpS88T7ryxH6dPUxsujt3jzW0wkwV
	 3QydTKu61ShwHl0gpN5eye+oBKxt9jzhd0v4MbnG35MlBWcgwLKlmOgESJ0bNFcD10E0e
	 xMsd/nAwbEhMrOorcF3oPHapFmDOO8NnJR+KAhTuP/YoGcS6rq4j6SpYupyLv6IjHrKt+
	 DmkloI8aH0rRIe2WQz+SvEkq6aB1DPRwWzVRF8j5AnNYGdZ+KX3GQopvKkVoNqDIRtpsY
	 KUors7nlZ/FlR6UGWrJ592Z9wffhSUCoH19nLYapH9GaVMktPPByXzvemoG7DaDSuyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588679;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=RkMML1RDtS/fBHmvGuyHbmlR8XWBDvbtGsgJlgqhxWw=;
	b=NaUEP8kK2XF8LSDUQZDRJWJ8bnD7Vthm3rvc8CvX99xhSzfaV+eKQrskerVAqI33TANl
	 ldGjcyEVmSqWhuLfQje4jesyglf1CY2agJ3j+dQ6VrW257ig3ASErlBqr/Hznblh348Ac
	 Ed497navIupfDt7WL9Q7O5JZz7SIZoLL76z6IiCpmbAPhlUcZ41pdte5gHCMQqUGqdSea
	 qNjTGbDextkMMXa1d4MmYIWXqZtiIXN2oyGIhACQm+KvL8B9eFIBZwZLqS/cw78bUQqD9
	 RH7OmYfzN7lMaYrzI0blnbVJOQGU+c9PSmzsYCC6Egfl5aQIieoSa9Pf0rTMQbHg9qg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796588679;
	bh=RkMML1RDtS/fBHmvGuyHbmlR8XWBDvbtGsgJlgqhxWw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=h2aNNp4/UWUr1C9Vtc1xzzFnhXcI81tyWTmnOUiL3KKUN2TEtlt0aITJQlxCcp9YN
	 oFMdCynsMG2hlu8WFI01zROscoBo8n2BsC4JioZgH+8EoEMgs+kUL86HfLn+dGpPvO
	 ct9Jux9qjZ4p8DLktuacvZFaVmcXkX1qa+kM1qmH87Fe+iVmX5I1arb/nCrFiSKku6
	 eYyD/0MmP2gDpZSzggX2vTL0tMuEsTJqe3z5viPMfN5uUlZLz3KPeUHP8sqVDjKmrE
	 4U7u5jofYPaMoKdOQCfY2NnMvgp8vSpwsHlYZ6gxNGU3Ldu3nkUVcKf2tj4xrD65Fq
	 1xJK+1VeLkOqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 493EA80C67;
	Sun,  6 Dec 2026 20:24:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 48F4731F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3A5F280C67
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:24:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ChckLoLqeBrI for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 20:24:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3219D80C55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3219D80C55
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 20:24:35 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id B52A713F86E;
 Sun,  6 Dec 2026 21:24:31 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 06 Dec 2026 21:24:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 06 Dec 2026 21:24:31 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org, Murat Demirten <mdemirten@yh.com.tr>
In-Reply-To: <20261206185820.370764-1-ps.report@gmx.net>
References: <20261206185820.370764-1-ps.report@gmx.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <dc318d0734721d055b4fbe12e6934db6@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v1] package/jpeg-turbo: security bump
 version to 3.2.1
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

On 06/12/2026 19:58, Peter Seiderer via buildroot wrote:
> - bump version to 3.2.1 (for details see [1])
> - remove 0001-libspng-Really-remove-gamma-correction-code.patch
>   (from upstream [2])
> 
> [1] https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.1
> [2] 
> https://github.com/libjpeg-turbo/libjpeg-turbo/commit/0da22762971551462cfad8f0b11cfb037472a4e8
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
