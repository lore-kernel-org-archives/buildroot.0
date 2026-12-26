Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F97606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dodVTT/r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CpwZI648
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9A6180C8B;
	Sat, 26 Dec 2026 14:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OWwGOWpLkYJ0; Sat, 26 Dec 2026 14:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 277C180CC5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293858;
	b=LuUCsp4te0fhD/E4VREtmBYLk6+8jWR6oXRGT58XVEsoT5JYWLV7Nei0MdRlqMffXhNQ
	 difSl1JBbAVu0xFl0MN2oXg2d8LCZeL5j7tQw5NKPbGcnmbkoa50cZK8F5Lox3WLK5ElV
	 oeNqXownJSA6svxTdGUWogN1DauIkEQ73oJfdGJA3z5LVcuzaJUF0b2odTORS2Bv4vvby
	 k28rqRfehOiOBr++tDHOg/kD4ru7bjtVCzIXXUWOzQFXGFbQlt9tyfPob/PdTiqMIfQEC
	 kvKaizhxbV1n18Chp7BK2l4YCsnQ3MvLDr9ibttQ66PvM67mPEG7HUxXWm8CW9ve1+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wfYQUL3soeozmxCy69hlWPlQ5hGsmry1Hh5JE9j/i3s=;
	b=TQpBhrNt8bj0s786jxl4E8syENoNPCO4gU2l1Z09PQlAFQVHV1VAqRMUXFxrngyMSz5a
	 fnHvShMnDLvshIAfNkzlOmm7Wi6EzB0fsnB0/zl93hjXWjRxcD/x53prWaial54bCi4e5
	 ium6UfeHWVv7AIsJXSwWzyd/oFeusJSiKePC8DXgwvrgvAxmRSKOmG1JUMlOvECXVKKrR
	 8R29uB37P7/bFvKCXpKzeDzu8ba3a72xe5a44ZkbWSNCCt3l7hXKIK2gEdCdOjLweaAF9
	 RUjxzk/+D7llCHhwSRAbusqWLrKSebp8KmwOJW4HK1HrXH91YdrWsjBrzFDNA4I/Qjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293858;
	bh=wfYQUL3soeozmxCy69hlWPlQ5hGsmry1Hh5JE9j/i3s=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dodVTT/rFOW+QXM57WoVqHnTLSVKSYlHllcganHCL+ZC8ftFfqI7uZ9NtTTxJiy+h
	 zdE3Kc5pCee1Xs6uIodFCVonHqjDnlfMc795FI5tasa8xCZyIdKrMRCMKTTVdQgMPx
	 r04YijTCeXw45B/UaOH+2TEZCJnx4ceyRW3jJDkIAejjJGYFgEQCpkt8cXaRf0/SQN
	 h9x0MyteIi+JBm1MIbx0x+1+u3os+I58qVOEyWAqXhtaf+2uDf7GFEtlaGRNlf9/Db
	 o78uMfkyfQ7qu6x7ECtK5DkQlTFV5G+Vg+socbh4M1fCKWw7dGMVj38TOOPEOFjsSg
	 zV4ZsOKLhvxpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 277C180CC5;
	Sat, 26 Dec 2026 14:04:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F1531A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5CE7D60606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lKwwYJ7Us4OC for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5C16060602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=CpwZI648
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C16060602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNSxFUJXbYILhSNTxh29E; Sat, 26 Dec 2026 15:04:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293847; bh=fifV5dE40Y5f7V93tY5nsH1uTghUVNPxmw/DKobJSME=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CpwZI648/keGYc/5yJ5JFo0loAOmtkMUWvDZTBquExUdTz0hBr5rR+SuHgQ1SNYPV
 i2nmC4BdBCLDg3Dps91AJU8K283KJFjtLXMGKgbreLxn2ZQzFbhjCgGTvtLbxQMmx8
 yGNw78/5WuAhbXwsGI0399JJ8W3iccoG1Z7KcPwZfmalg4aW1oeyCNnJ0VuDMTtZW2
 L18BnK78WwG8iPX4vT+nI3hKZ7ivn2fChPZOmCVXUCqvgtx1adps+XoPYkQPgMIg7z
 DWgXvuqA7Ert4fayFZLV/czeIm0492c1pE+gQKE811M1coH+6+Cf9ekQHpmHK3JVOU
 XdFBh9AsscO8Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106135416.1844554-2-buildroot@heine.tech>
References: <20261106135416.1844554-2-buildroot@heine.tech>
Message-ID: <179829384729.2885404.13867519957466062958@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMdvWvCtnNZ91Xtz5AO6/CeiKDTUm/zquVSThGnOU2T11j0dUa0gCTuOmDYdSIaVC1Qq+zN4dVf5RvwNDyMtpA/y2qN8NTkodl1Tnl7SYpchs3Azum/g
 d6BSUZekmqShd3y6Rtm/cEs9rdDECn88bUaSwOwzYvA2XCED7irbhMyuBvGZ+SgfZFANen0/Jed6xUOC9d+Dyfg68u7LHwMvy4SgSCK+XrgKcBXeM5zFtqiN
 C1l3wU30GWTmUtOfwAgX/j7VSbQ5Fdb0pcAHAChwg8c=
Subject: Re: [Buildroot] [PATCH] package/harfbuzz: fix race during
 compilation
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

> ++hb_gpu_shader_headers = []

Master already has this dependency in HarfBuzz 15.2.0. In
src/meson.build the custom targets go into hb_gpu_shader_headers
and the GPU library takes that list as an input.

I ran make harfbuzz-patch on both trees. It passes on master and
rejects both hunks of 0002 as already applied with this patch.
I think we can mark this one superseded.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
