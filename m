Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADBA606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZLgWSLL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RuuprGfc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F87260AE1;
	Tue, 22 Dec 2026 18:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NzLL407zN_Mi; Tue, 22 Dec 2026 18:39:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2266360AD2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964759;
	b=NJIRa1RspqKo6kFJcjQsKWcFrnSKReU5mc+VW6FcaTPyKTYEIFwUNjQu2z/FKGw8q0bh
	 7T7ZTNvqqbylsMo1EcHjrezkMqEihGUKrvVFMZOL9Sotco0KoW2BbEYn/6SahQgk31imB
	 i5hR6bvC6qmRC1vjS6uhZVxynqropEHmIU2EGq/fSHy8k4aub6eYRe+VrEbsaJL2x27M6
	 zMyE7VOv2qHv5NmfiryFzKO0GWO0KofSOdk0ZkqCkJgmsM74YPL/pvQjSt4K+S80RZWI2
	 f3FHUDUkyc92edpGI/Q7KgrU3sR3FH5a2+L6zt6QHABhm9eV6AoELkXdrOYWrZVB1og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Xv6gr+Re/iqdCgxaOS6aGcvaywoS3a2gLKrzIrhgVK8=;
	b=gcTz/aA5N6cqqZkI7wGl1DrZj1uC32eB7pE2nEdtwQP81KFYCiZm82ladxJsxhBRnKtx
	 +L0CTshTI67cPSzWg6M1HlVZLF5CFXCt+ES6qJacO1K63iXeUKg/Yk51ZYDueOgZV5Rgq
	 6I+qklR+c3DJMBV+hQRK2lniS1Oue+aJU4epNHsjFhfRA098UxogHJqW5xF3TR/un5HZ1
	 gnc/+8rIfX9FBlVI1Y+KLLLx8HD2zzuvZX5Q0LLEhs/Vywp0hQNgdeecTjThdknN+WLRq
	 9qBVo27Ye9FYgYNPodmyeQ6BkV4uFwEJvggXqFAH6fIRsKunja9gvXkHK/mbpcPNp5g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964759;
	bh=Xv6gr+Re/iqdCgxaOS6aGcvaywoS3a2gLKrzIrhgVK8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZLgWSLL7ZaycXtidA3n5SpgUIUo1HVJyVKEHKGwT6MOexNu9wzNt53BqF9BuLVExt
	 DTpsC/JlV1bxVqbdPj8U47CPuukM+J690t853Kn4QGkUYws/MR2gQvTwjxgGVYjvVW
	 Gl7Km1Mr+ddvm5qB/xUZrLWLocKKnsMr89Ixh6lFPqCbpwQjyHFEhtt89XJ++pXowi
	 c/Ap/DRjBFFa8CZ7ZRj8PABt6oGMkP8Tux3AqJPhSICOxMQHXDJGznU/fVuCEXFT5e
	 6VoPErdbWgdXbbh1vOFnNn4M2CNAjIM6pZww07cdhpxBrYg8kMZmuSgqXr+DZsqkL8
	 DsA/iFmrkJZ/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2266360AD2;
	Tue, 22 Dec 2026 18:39:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 592A1352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4B4DD40670
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F-2cQmJCrY8h for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2435340635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=RuuprGfc
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2435340635
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lRxAW4Z83fQg4lRxTXGE; Tue, 22 Dec 2026 19:39:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964749; bh=7ITOaSljYC2jld12FS/MjvGOdwnMxqFocxTYRe8157E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=RuuprGfcLMei4TFPwz4ZlEWfD8glQYq7JBO22Uu55mLX0iEx8c062HlTvO56VGqPp
 jLhWh08KKqsIJQw0PzTpwARy82NpqKXZlDBibafyfe9XpMu89dywv2x86pjkR8CZtN
 jSYqK+ZxSrAw7ruxgxojhpIg5hWNjdJNfaGB38LMISBqNFm7RZDm3ZNgPEluLksYjU
 PqfE3Qzs1+g6o3vnNDuBYm7XDizO2Rxu8IDVrYUv3hpn2IBiFtFlmoocZwg4hXRc29
 91wRo3K8c4tTVjfxkpbaBEf9HV7H80biaVuMef4BIYwTtJrV4+R4s8Z83waJRC4pWT
 z1FMo4epZOwLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:09 +0100
Message-ID: <179796467260.2252777.4381113519289134915@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260508075302.159793-1-chakrabortyshubham66@gmail.com>
References: <20260508075302.159793-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHGa9ifmKAumLJApBzhbSZym3aW89bzDSZ2B0n654ytufm+5XXNFVZ0UWeotokbv3yC9IqZ/dD23PEBIqyWcy2uAkWpbvUJ2o4za9Zisxa/86G+naISE
 1j1PRsH0Fm/b0EXgoA/S3brEjBwMAgvTNIfPMpkxRi5+OGQEYW2uQEWtmWafRcZh6D5WzFk8T47FmMEEMz+Q3pnNylL+SNJfR0Tzzq7sHcYPrOCdT5iMHHZU
 d/Jx6hIZzAK8dVXsbvFL2J3x5FS8riBqcc/z98FH8Og=
Subject: Re: [Buildroot] [PATCH] package/ace: bump to version 8.0.5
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> +ACE_VERSION = 8.0.5

I tried this on master. The existing Vanderbilt URL redirects to HTTPS,
where wget rejected the expired certificate. The Buildroot mirrors
returned 404 for this version.

Could you switch ACE_SITE to the upstream GitHub release? I tested this
value.

ACE_SITE =
https://github.com/DOCGroup/ACE_TAO/releases/download/ACE%2BTAO-8_0_5

The archive matches your SHA-256 and COPYING still matches the existing
hash. Please derive the release tag from ACE_VERSION.

> +ACE_CPPFLAGS = $(TARGET_CPPFLAGS) -std=c++17

With only the site overridden, the x86-64 glibc build passed and
installed libACE.so.8.0.5. I did not test the minimum GCC version.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
