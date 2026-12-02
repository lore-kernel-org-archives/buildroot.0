Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77B7606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 06:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T6a0cSOL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=g0EuTqhP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7935480EA0;
	Wed,  2 Dec 2026 06:40:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PMx8vdUtUfHV; Wed,  2 Dec 2026 06:40:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3823780E8C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796193621;
	b=L5wdsuVAzH3MRNvff86OY8LkklmE4Y/LV62GJkyNOTnrm9SWg6kIm6+Vmr1jlNzN8Wpz
	 Zgq9xBb36gb1xDBc8+f+2Gfv8R2GU977rgs5zfe65KepaufVjt+yVRsFhTWff4Syeg9xT
	 DEN054ZDI7bCm5i8SHY5Tm2LmzDXaW8/BoT5T9N7Bh2prv/R15BuqXye3P5i6vGPAlQ2M
	 3kiKID0JIqQKXLSDOtB9p0atDRgCXD889bmhw5kuD8o4eRhDLTN/tzD3BetQuWfn2Upjj
	 TTmbCDTDs7F6FGx1qdmqjx6VP87rm7usoJLi3B2hOcJaC0jt+JX/cj1tzvFktFv8ucA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796193621;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+mX2uhmjrz9KOucPYbhkOoYpx8QMugjq03juOWH1shk=;
	b=fsUH1zp1W5baZigmcM6lTALeouPkuavE7hNtDiHEBCGqFOB4XqQ3pgrEHv/qMluGG6MK
	 buV0lvXIKZcc0o5tsn60WTuGYmzlktnJXq1TbePeDuZ+c4DjWMCUnP4Fed+TgJ8HWCrJK
	 lnLPfFFP203GuKqAJoDxr+Ovq+gYsaEbntRwg34U9WFW/ZhTnDnegKUNS0A2Z7Cs8rMOg
	 jsqQxPvG++p2pOdcW/6oVrlQ/ACPkR8X6+lg7xnhyTgeIrabKiI1Gws4B7XVPIFFc683l
	 koa7kvHgkKDy0fz2twCbDmYTzmL3ZuxXJO2ep/Y5L0w26d7J8JJubgN3Wr3F+O9ac0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796193621;
	bh=+mX2uhmjrz9KOucPYbhkOoYpx8QMugjq03juOWH1shk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T6a0cSOLaaMIwZQjyccR8LdOc/OQewGCirS5cReQ38u03nABDPvkpZ8FA0sMypkcJ
	 MAyxTzy1bVJFsc11rWUddr3dcvWQDDhVRdyq1qG3DDRyRyVTJEHImlmtmFRQ4QjyvY
	 HbWgGB6fsMw289TlNMGYwJbsoIh+Y3Z7M/fBZmqENKe27rj2LZKFFLoqgKTb36TSyb
	 OO7K/3HJTZj4EjUFxXzt2Is0MNecpt8j+7drVchi5mcg3O7Or8XcTTArdTG04R/udz
	 wta7PVTgt8YkN8uBR4iIC2BrNpHq0cAOD9aKq477+/EkyTOJcpn9s7pRTRSDW+g92k
	 UMmCHTi8Z3aHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3823780E8C;
	Wed,  2 Dec 2026 06:40:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 00FD53D9
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 06:40:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB26E6076A
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 06:40:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lBJ7dCzLnMog for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 06:40:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6C7E1606F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=g0EuTqhP
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6C7E1606F5
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 06:40:16 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=g0EuTqhP/PJnEXoBOPqfteZTG7ph59RNv5g7Rjs3/WN3+HBE0U4fzuegtaFLb1s25MOWuR0b0VyCfbTUfTTnshCswIgk5xhw6fJbiH5amYz1QnHuMXyey4hAKNTbKHjSzEzuKdxZpn7T36WkL85f5rJ96fgdfbasoPFwaK8y5WtyZ5sJ6DhHrW0waFgvTSEF8/za+P3o/mWMF4/90moI2IsHf6k63Dw7N12YuqPu6+iHrW/HphjbYiMbWFrWaVo2DkNIVBXjphxy9s2fdQ8LJJn77VVayWb95gf7YzNDduuGXZizB8LyKtpzFDJQbxYkfLxKXM3ej9Nd0o3NItq6ug==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=KnpzPUbm8BX9O636HcQycmjRLRoqjWuBy417IYLvi2g=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1430070864; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 02 Dec 2026 06:40:10 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xYe0f-00000004HYE-22dC;
 Wed, 02 Dec 2026 07:40:09 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201074354.17845-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Tue, 1 Dec 2026 08:43:54 +0100")
References: <20261201074354.17845-1-bernd@kuhls.net>
Date: Wed, 02 Dec 2026 07:40:09 +0100
Message-ID: <87jylsxk1i.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 5.15.x,
 5.10.x series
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Update the latest kernel releases to:
 >  - 5.15.226 -> 5.15.227
 >  - 5.10.275 -> 5.10.276

FYI, those are now EOL, so we should drop them for 2027.02:

https://lwn.net/Articles/1110634/

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
