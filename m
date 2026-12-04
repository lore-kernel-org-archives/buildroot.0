Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BF2606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F1NkfFFS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=lIlbkHDE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3FB9E84F4D;
	Fri,  4 Dec 2026 08:32:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eNM4GAQ2pG86; Fri,  4 Dec 2026 08:32:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8EEFF85674
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373148;
	b=cvgY4sXFkHsNE2ozZt0b2bN0b3h5o9O0XFx3fvNsXalfaA9QRY/hOJ0x9hguontLnpiW
	 tGob4/N86sCNwLK9bGQ4g0nTSShdXUsCoOSr4h8yCK6iR+A5ZqEyu9X2IPT4EuUo37bXk
	 bsN9aYr5O03sEwEeFoC6dwTml8mK2boO3JH6lrGdWhXW3QE6mHuJxhYt3ND6hmGc3UMUR
	 juMhXN2uQttQxAbtQCLcHgUKvwMwUth0mBJDcH1Ug2W77XTAk80jiBmJFCp6w4shrxty3
	 Dn6WJb/705nz+Xs4P9MH1MKdSo+PLhvoqylsQyhQoj671VfrmP7oZ3Jzfcfw/yedy4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9qXYa5vRJtHENgdULUr2eMp69l7M2c/KSaIITRaeWlE=;
	b=J8DKpsG1LETwIVJ+Z5glnLUaq4HnxDtB5YnGAgbUeD50qhk4t+WexiePFSpjzCN913YW
	 RVpntKkvXSGic5VH4iK7f36acLf9HtEXX4iQjBiU3PhDTlAz6l+prOZMG2DSBICGZ657a
	 6rpwaDTuEDRjO3jrU2JzHffSErLZ6Anlu/qIuGRlS2mtzD2JVQTR5ZSF4/EUfffaH/lBO
	 z4tapXNEGL2nwz3u0dGRwIDDGzFHrw90iuNAOr3RsPZUlZF+YhQq2g1kVE6KHP5U8ik5B
	 RgUIw8d+uFa2MNbDi7MoK3wtjtZLtRLPQD+nKK6pSr+jF1jJW2R/vXGVukolxUfDUWw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796373148;
	bh=9qXYa5vRJtHENgdULUr2eMp69l7M2c/KSaIITRaeWlE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F1NkfFFSTB2655mZXnAFkqUwCfqkAs5v+tSnm+j4nlcjJPh+AoHjC378Mg7b5yffB
	 laQJ9l6tjIfXUOP5v28xNX1r6vVdsdBA7kLpEn2vogtFaAAThvPsxrE5LZ4mCgPOR2
	 Sy+bfmg5t/0rXEUscoxL/9sgvB6eq9sgmPv1wRClu3c2l5uzZyf4nnKnHyjfo1kN0q
	 gc9P9VRP18tvGbQ82f4CtL0Hzvod7kBZ+kzPt2KzP+0YBk1CuwHvsQpm2aEqVX4tRR
	 uEjirLjc/ZiPBtASLaikn5r+IUhyyR03NySNTE+JM6LV1qbDSCeusqI+x3hgvZH97M
	 zpEYfxqqMKIcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8EEFF85674;
	Fri,  4 Dec 2026 08:32:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8BD5C2A8
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 71AFA61672
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q7nos2wfkOca for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 08:32:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27D9F60898
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=lIlbkHDE
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 27D9F60898
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 08:32:25 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=lIlbkHDEUVzAHrjidLSAySBltJthjy2lsT+jWB/lJk3O+8hYPIs6Ay6Ih8/zIWu1coxNDfky1Zs4kzCacgGXP7tq4mccbM8Wm4FK31Evz4NJiNGcLGkrRvgtBOdhqPHR1g8qq23Pwi3ryKV87t5bYxm0cU4FXEuN/dS4baC982RkBxCzD/mNZUkCy0CoMPXqJaGE5WyweaDGxys7gUChb+nLwLU3prM48EaOSDRAmLyPUpz6sJIwsExT72p0gN3O1jaZRmkfcVYTm5D+du+N2sEs7wvwXiE4lgGIHQApC93pofGqzBRi2MggRpxrEjdyYoqTm5SlX9B9eKBQHcsUhw==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=WUB9kWRz1SyCK8HrYH1IxG2AhpbXdNulHQOEVL0KjPg=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 10793167;
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 08:32:18 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xZOiG-000000092wl-4Aay;
 Fri, 04 Dec 2026 09:32:16 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201182108.76365-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Tue, 1 Dec 2026 19:21:06 +0100")
References: <20261201182108.76365-1-bernd@kuhls.net>
Date: Fri, 04 Dec 2026 09:32:16 +0100
Message-ID: <87mrqlla3z.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/3] package/kodi-pvr-hts: bump version to
 22.9.8-Piers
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > https://github.com/kodi-pvr/pvr.hts/releases/tag/22.9.8-Piers
 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
