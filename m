Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D3F606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 11:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VVWRhOrc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78D8960664;
	Sat,  5 Dec 2026 11:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uaVIblRCvKYi; Sat,  5 Dec 2026 11:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B654605F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796471955;
	b=WbhVXVGLaYzJS6LFBZVB724Qw5LcoDM/umvCCNM+67dSCIceHhfjD3T/m4lwotbGufEl
	 4xmGw1ocHltfVnGCVwoCTwbLtulQj9YTCxPl0wBcGfK3DAysI93ohwAANyyl9e2WH0tUv
	 pbScv+kNQ/hkquxh/O2TjIu1b8IM6Der2/LaoVmyCKI3/NMqLvmyGPF7sdvO1Ee/i16Eq
	 lPyNZD3z1stzfhWTvk5LNxHiiu+woBgSlLiCh4stg86M6/1zKiCCRrNKH0Sa0pDJOANWL
	 abK+aL/s1k0f40hFYTYFYBMQrK4qQulqo8Gc6gD1l6uuQKIR0KkbNIv4j8a+2M81a+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796471955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=EdmfmIJj7pKjfmVIuydeBbZ2UlgIAKjblBX+8ytYGgQ=;
	b=fjKB7ed8Z4DZwclMA7kaEqT8Mo5g/QUgyo4Bn03c5Q8kIceInBQctZLXfdAhKnhtt60T
	 zwQ3rvElgHpTvueZSniQzWtYa2EK/0JHHzcfYwPfvQpB09TFLASLJjs6Xk60XfgKCM5oP
	 yTKGwIhrlM/cTOSMpOJzQGBJXFk9aBdCvlAGkIB7m+JHAL4uBjmr3ucey7FDtDsLAC4NS
	 DbyA+ClTnAyVRVKjKz3HE7ej1OHtA8n2z5UZpoKxN8fnUcnlE1HAMtBJZbbwz1rpsOhty
	 265M6am2FQnTkCMan86Ed14bt9nj6kXO8okAp1RpRY3fJZcgigKaeBntQdqBaTiVcVw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796471955;
	bh=EdmfmIJj7pKjfmVIuydeBbZ2UlgIAKjblBX+8ytYGgQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VVWRhOrcPK1pQfRhw7jgR2yJN7zymXl8c5mcSSGMdzrn/7TrA83RcMR5n5WN8wJrx
	 H/YhUJLPLKMvg62BY0KzojDwWnRRK1RGesn21jnRlRyiuosi/5tD6rNlWG/FcKw3t8
	 2vkYCvRvQeTPfXfIhzCiVfXdJNQYgpGYx/A2mgaTqlVMEhWBxqnH9TmgtH8ZTevBA8
	 Kstv8s99kIsISRZayIHZVeI1gtdAlAqin8YRhHNvBYDafw1SUgDpJfvbInlrLUXgRV
	 RvQojNxLNVfriNEToZSErhf75DPGWfsKh964YpcmUWStAmHJwHXMmQEG4v9ydpHwxm
	 FMFLF182dWmcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B654605F0;
	Sat,  5 Dec 2026 11:59:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DA152FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E79B7605F0
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0bZ8BxH2UuHx for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 11:59:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E3DC0605D0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E3DC0605D0
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:12 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 307332003C1;
 Sat,  5 Dec 2026 12:59:09 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 12:59:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:59:08 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201023652.1875454-1-james.hilliard1@gmail.com>
References: <20261201023652.1875454-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <ca5cd66dee2948d1e918fc72e6684822@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/python-grpcio: bump to version
 1.86.0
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

On 01/12/2026 03:36, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
