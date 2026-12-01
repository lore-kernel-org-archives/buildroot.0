Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085F0606A32E
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hMKZHFA5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC2CA81E8A;
	Tue,  1 Dec 2026 22:32:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id doHcelCPM_iv; Tue,  1 Dec 2026 22:32:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0D31181EF5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796164341;
	b=AnEUz+2qXEHyFljamNNUox12TRABWvFaV+Ovm40PPpFHq4H15UT6/rMyvFsQ9bO6jg6x
	 KACqhQ1PTRhUw+EAP5q0HNMflrLWS+vYw7HOYZHZVnxhjtVPhBOProkX4gwObp4BBo6Im
	 JwghpYomD9st6Y1weppEdHo9GIyE0nkVyrOaOIdR4O5GcwtIObRcLzV+TXARWPTkEcsgE
	 7zfecZjYTe03UpADHSRZ1cYdONowBC/Myl5nbuYA11/Bx4dR5sxP1Pw0XPJkeYu3Fw1Zr
	 2pML1MyFHXVBikCGjuSz22ORfEy6ZCSovejGMTB7/k8uAZ/ZVvyJwd6fKZgqEUdUS0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796164341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=bvdhvUGZMPHiUsc8NtXZ2p9yEDJtNhKpJIWZd//OM2I=;
	b=Qq+sDMkWd8fg6DPAqKF+KSMcX8nrPE6kCVs25W6hVlpIgxsEvmb2r+6QBgTNXE40O7Ul
	 HEm1Yn5jPlqAbz7PyK2FACoDraqsydjAmdO31PKn41OqISgmTD26poS+//crN2wb7tYtJ
	 VIQoxoZjGbQ20lWOvRBm7jrWmdsD26/BMrlnf3sNtXVZvJ4WIX9ULp9EBpKbjzZWA0Kmd
	 2U7smijEjTnAL9YXANbwvjNC/mCPb9xRY18/jDFIG5jHTfwPa4LXEdoGYTdTmxqbvTLIg
	 0MFXNgPDMSJvi4kYccEAz3exiqB9PJdZ21SforZ/91uiFMH7IvfZjSRNeigemG0ei/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796164341;
	bh=bvdhvUGZMPHiUsc8NtXZ2p9yEDJtNhKpJIWZd//OM2I=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hMKZHFA51xXOlHjoRGdv7/hGTS9b29Kj5v9gaTrm4IfHhvbm2IFW2D9h076Q5lXsQ
	 C6nZlz3qFksWDAhcFIr5yWiutHpQ8rv3edwSkWBbd/1Xc0XcNVLeiqxgY6oySWEtIC
	 QCBIQAiQpzinPYJ7sPp4isZw8Q1PJ9h51vKcrMzbAAdsMe5xpxkFEytIH0F+dybACX
	 O1+VIN0fGa4ROfwXWxGo/0sfE0nsaPq/3ObEtrR+0E/H8Rjh4ra+0utA3Ry25EtnYs
	 0MbTx82oxWZkZB3c4vzO1q6rxgEN7Vr8vaVsAcFaXzmQDcdbKvclemZa4RavLdendt
	 +ndSEmPerUgBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D31181EF5;
	Tue,  1 Dec 2026 22:32:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 83A132E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:32:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75B444008A
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:32:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kAM_lC71ftJF for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:32:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9EB6C4038B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9EB6C4038B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:32:18 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id C7ACF5FF88;
 Tue,  1 Dec 2026 23:32:15 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:32:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:32:15 +0100
To: Adrian Perez de Castro <aperez@igalia.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201011828.1666449-1-aperez@igalia.com>
References: <20261201011828.1666449-1-aperez@igalia.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <fbfb31d0e2f18630a2b4f85937b0627b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/woff2: security bump to version
 1.0.3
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

On 01/12/2026 02:18, Adrian Perez de Castro wrote:
> Release 1.0.3 includes a few security fixes and includes the contents
> of two of the patches, which can get dropped. Release notes:
> 
>   https://github.com/google/woff2/releases/tag/v1.0.3
> 
> Signed-off-by: Adrian Perez de Castro <aperez@igalia.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
