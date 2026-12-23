Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D162D606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oc5249fo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mTJ1yy+j
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AEEDC40357;
	Wed, 23 Dec 2026 11:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ILuuZzhIQb5x; Wed, 23 Dec 2026 11:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C7A0540B3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024256;
	b=qGA5Ie4tdNfCrRoNQiizPRPAxWaRKLCRvORImX+WpTWb1cRMakGppKJv/aTrOGtKC65u
	 yRFCYyJT9ICLDUUIOUsQ0WOS5G5sQRMVYhproPREYpDP3SE540wm5z2gp2+ozMtXaU7F+
	 sD2eY4bSxLTIKIXL+nZPkaLfmZAGZUjJ6P8cr6spg1PvSBJvm+ytLO9isNBMkT1Gc9IHU
	 Y2Z9dnI8dZO3J7gKXhJQCsyrbBB6Us9uU6C6VTZdAjFiKgGxbIT1iQWsd6Xx24Xe6C0My
	 1sGOjGsDWCbZw9xLrJYLz2ZnoTjofU2GsIAHeE5FG2WOWyHqfIowII/xcwnJek0a7vw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M9LU1uz/K4olGpqNCFTdCvZztTZ/flAedpadeErHoO0=;
	b=FpFCu/HaLfRr+P2NMpFTSglZa7B3YGNfY+2sZOudcoT+RWVuhL1SJTTqvT76VBVhcCyt
	 tvwqsFON0JdmpAf3ku3dCWjBaQ1PYCqEhiHbNVjK8YJOXTutfX0PKSi/9nV4jji3dHG+q
	 m6DvZ6nXDWibNGfjmmrbqTZtlXibwxRlS3CVeV17l6d7gKZdC8Ps3prjgJwwb9rjC7eV3
	 PTzNxdC0Mna60H4KcsxB4h2HHH8MCK0Oy7x93AWE0PCqppQHfB/jfWZC+t39n3Lw07LIW
	 XBMlOWuxeg7WdpJmpNNuwT7yLjz2IxO654zSwkxZ7fxU8R5xJS6wAbp3PcpDLWa/NZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mTJ1yy+j;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024256;
	bh=M9LU1uz/K4olGpqNCFTdCvZztTZ/flAedpadeErHoO0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oc5249foP6+YhkN7pIqFiFbw5XJIsrPknCHybs8ENaviI6BMrM8GUhffbXvrr2ToA
	 YQqIOIz4Q0cCULi8l/TxMVi+5H6xDwvrNtJhkcgORYyVloh8kc4+Gs+xguN4rxRdKH
	 SGTBO3oMAHG6W2Gly0HLWxxdid1rwpXHKufD1v1Ww7+S+YQDKcbkpVvMMhUQ54fiNK
	 tmK60P/p/u23Tyw55LhfZ8B8PGKMnlv2Wp2iPBzXqkiMgekkKSTb5lgbJkFe/ywAXN
	 SonNM+awxlGCZlFxF7t6JOn/1l4A0j7MuMQ7ebKrOB0wo/qeEZqJ2jx/dDSxaK45e/
	 e3pJpuig5cq8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7A0540B3C;
	Wed, 23 Dec 2026 11:10:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E0DF2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4D61840B2E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KLpQtaF_MQqC for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ADEC640357
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mTJ1yy+j
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ADEC640357
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:49 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKF5x6GW66VShgKF5xiMTa; Wed, 23 Dec 2026 12:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024248; bh=DgrwNJkl2uMD8tvhm8vi5OGSrsc0NIZz8DuLT9RWlmk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mTJ1yy+jMFB6zhT9TlVOUO+J57Jzd29pFir8RcrYYzo8izCjZ2/c0p4Xfr6OxcwLx
 1IfglMeC4T8PVsDskzcyKR0RuEXeZC30Rg4BA0eaQoNLOSnYxxjzp1TDfD98eFRbfr
 bm42S0jiW3rAhDJ2EiPyiKtmPOl+RVwnU7+fGoGY1+5R2uWOQG6F5x0DgHEXNbBHS7
 oWbDY5xJZFHwja3yf6yTyNDwC47DbKiVfmmxr6ZcSgB3D2qCNFdd8pH+mYbkyP5ngv
 cJo3FTAUVjDA2HzuVQ3lP+mhIMLsLpdUoQXybumvjtjI235ejPK7VBYscmlBvs8dsc
 rQDrN6TZHfqQg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Philippe Nunes <nunes.philippe@free.fr>
Cc: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:10:47 +0100
Message-ID: <20261223111047.1771141-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260707161000.629475-3-nunes.philippe@free.fr>
References: <20260701121937.346945-1-nunes.philippe@free.fr>
 <20260707161000.629475-1-nunes.philippe@free.fr>
 <20260707161000.629475-3-nunes.philippe@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBo8uP0gHZV0O1CF1+2tSebvsTSMtWquu0O056CUACwHmv8w3LJbqh8A4tcxdZ5YdYOVNHhKj00NkBGAT5jkqFJXI9I8aeV7BRa+fSPacJ/NZcgU8w+I
 TiYG5Ko+gKbxjm5PB3Ji8YRaPxdXZnceAUR3/rYgPTAjJhzfStNRBgSJzI8ihM7yqpV+BEwcEZU50Tc/8GKinTbDfI9OyHTdiHV4lKswNEU2OQS9se8GRNJE
 zPSlPVNhmzfr9+zGFbH+Gu+y59pU1U5sVmEUkk07WK4=
Subject: Re: [Buildroot] [PATCH v2 2/3] package/libqoriq-rcw: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philippe,

> +LIBQORIQ_RCW_DEPENDENCIES = mcpp
> +HOST_LIBQORIQ_RCW_DEPENDENCIES = host-mcpp

I could only find patches 2/3 and 3/3 in Patchwork series 154. On master
19df2a53bd I get "No rule to make target 'host-mcpp'". The target mcpp
package is also missing. Could you point me to the prerequisite or
resend 1/3 so both variants can be built?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
