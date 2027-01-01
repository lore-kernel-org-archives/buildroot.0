Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19C4606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 00:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bbgvFb2h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B31D5606EE;
	Fri,  1 Jan 2027 00:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xzmt-BIXv5pL; Fri,  1 Jan 2027 00:17:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D45B5606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798762628;
	b=gRFff7rGPAiuZNHCoRNaeXAtc2OEA05V3sVbNUkkLQMJPzT9Z4EZFc7ziLA4NmZ3DUj0
	 pNYtUrvvLooOLLUpYVtaTWXPGelQJ5/oqrAk2F4HIpJ1So74g1yyGE6Wdv7U2urLsvABi
	 0bf5UBplkXsO5iRB75WjpEuDKkve8PPzACtxd8Rpi9oWhwClqH16UW+IcUFYX1IqmTlX4
	 bVMe31z+ipUlQA0xZLSVPGwg6CxMxqb9TxhAGqlLYaKt1hmSdmAGFXmVHP9Z4hOoHAgyf
	 uO8EN4Sls2H1DttQH0XV+qEncW+IRXj6gCQ1KszgAy4oj0b4IDZiSKEEvRmt1cWjSgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798762628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WBPnCyYDIBbXBHNF2TsGYCCjTS4Xk1sa0Kr9Wj0YmCc=;
	b=N5kQ7sVIwsy4nrT91QVfYiMxiW19jgTDDTICYhIX9OVbhyTGK9FRHOXccfS0wzccO3ew
	 Z8eXCOoApI+2+UYFMwBV+IdIU32T52CcePA+GFcvq54KB4kAzDpo8DOwQ1eX8lvd161LK
	 sL7IuzTbCuZIbI9jzaUU/eCq9gBzU0w/sitl7t6cSsK4CeJVkxkkyNTBSrwDKKRDhWdAt
	 +3byAK9BO/JRcSv/tHCm6983oVoovTQPg2EATesM7M+LVQhhBmGNwuwWtxFSLI/wpsQtA
	 5p1mULLjrXJc4wEwZoO44H6MEx6ZQBv4CyqSPZBSLKu0ixXX0OVVaspfC+H0E3HApaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798762627;
	bh=WBPnCyYDIBbXBHNF2TsGYCCjTS4Xk1sa0Kr9Wj0YmCc=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=bbgvFb2h66Mw7/ttzSFkJ4MwPsJVq2JloMXtxcKZUedaqp92E5xeNWoPqvt2YDNnD
	 BPXD/VOsob1uJA0MxhyWuPd6qrRCxzGHfqBcH2wuGJpDZJ+8LOLFWxID6bBfXaUuYb
	 R+6rBZrabfOhxKIuDOZOzHY4nwHLmaX9rtQOMcsTPz9oR8to7BDbseYxq2s7w3qYWu
	 WdpOxx2ckRQ/sspR9OqJKlZVUCYLKGmAf6Dm/eFBa9TfCCTMYmGK+wSkr8Rla+AAcL
	 B2bItI+OQeW8kxzjOi+6oOWKufqBxLFv0EWTRoohveyWiuO6o4Zt6cKuylpaoze4aC
	 JuR4yxhVIVVfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D45B5606BF;
	Fri,  1 Jan 2027 00:17:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 00CDC43
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DAA9B808A6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PEF8oyyyTIjs for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 00:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D587880702
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D587880702
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:17:04 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so11907428a12.2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:17:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762622; x=1799367422;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NB4SFlwGYefAYriVto85CUu09FbNtee4BKGQIK6kPVg=;
 b=wVpOyq7RVf4E5EWI+S3F2Duu6cxLFDffzPQqVO/9ZPdJtC2rp/diXP0liwagv0uI8c
 Dczdh+5TK72CQMFWLUoCJpqPFSRAzAWc6McwBRLPjhaEqrCSeL7EMCtqb06/Ecy+Qz6y
 9MpIjQkJE90aYaeemuHTCS1LnBLfjxBlZ0UOW7denhTQC9Ic+OJHNjn6dX35yhg5+ODW
 HQsHv95eOvNLu+329Wy5U/aaTaUYG9ke1h6KU6MRRRxsTlXeNCfBFT1Pl84hBJMgBtSa
 O3kU2zfEppsfr99S5Mjtwmrt8RdF2YdCUjc5pHq3MqvPN/4QW3yfGeZ24/Hp/W8d+sWU
 xzmw==
X-Gm-Message-State: AB4q+uFq/6HjIRwqoRh6jNAfXIY+nu0np08aB1PZr3jCGZslASBGgb1a
 0XgW5sKfllkIdDJ3ykKWiewxja1Z0T5nMxmQTaGia4Ut4Z5Z+AXwhIGsvVybiQ==
X-Gm-Gg: AZFdTZfvu1KqpbfRHZv619YJxaGfaIQ7CBm+y9C0j7u2WmH7pwr8Rpgi5bPkzTo0hP4
 XNnEI0vkhT60ODs2SyQcTS6S2gzwc6EmSzHDpay9DK6QpKCW3b7eNFx2zduaqSW2IOi7PSNz3B5
 V8uQiZsfeybez2b/vXJao9yqSOZhQJ9Z8MSbeqTgSqtD69BXOI1a3QXMX2Sm4Z7zDk6D5aOo35p
 RWUzfajwudxATySsjRAqWpn9K9SGAlDi39d/GyVEZ2Rs+FVh62+6rsISK3iSes9oBOzl9+u5DhW
 3afjG+7kKFpgzFZ7CX//ZUtJ7PwIVeoVjyWdQP6c1ASwSKIK4buFuQu+PajoxnVJ718rmAZxd4Y
 TVTD5iBtvhIJfPVaa0ArACOAj/TKdMOS8PsPYFmW7v+wKwOGl0HJnOParbLzUg382NDypfVErqC
 XwwjcYE3Lfc31JBwWzcRwQqvWtWqCOLPRvPgKvUK3kjNByWerSUJQllzxUDaQn2NjoVqxQ4DM+M
 X1If/TOIEbo3kdeW+uIhx+2egqe5Rc3iSBSOVq6PrfGTtEPAuLU6w/ykZP6+cSzPOGF6X6M0geZ
 FPAIcWImj5qRDQdCDUKaPCep9xTzdfDbwhJh8A4Ge6HW7qQi4l6hzoQTtbZGEm2C8K/iYpciFl9
 QAXyutbMRXaGSBuRwVajZawj9ge6nhw==
X-Received: by 2002:a05:6402:4591:b0:6ca:5eae:fa6 with SMTP id
 4fb4d7f45d1cf-6d2ff301400mr15407899a12.24.1798762622378; 
 Thu, 31 Dec 2026 16:17:02 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d2ed85041bsm9336524a12.6.2026.12.31.16.17.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:17:01 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 01:17:01 +0100
Message-Id: <20270101001701.2140717-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179829993278.3125045.16549401532614275601@benettiengineering.com>
References: <20261116124756.2829649-1-yegorslists@googlemail.com>
 <179829993278.3125045.16549401532614275601@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/ltrace: fix build with uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On Sat, Dec 26, 2026 at 4:45 PM Giulio Benetti
<giulio.benetti@benettiengineering.com> wrote:
>
> > ++#if defined(__powerpc64__) && defined(PPC64_LOCAL_ENTRY_OFFSET)
>
> The guard also skips the adjustment on a PowerPC64 target whose headers
> lack PPC64_LOCAL_ENTRY_OFFSET. Does ltrace still find the right entry
> point for ELFv2 functions in that case? A non-PowerPC build won't cover
> that branch.

No, it wouldn't, but such a target doesn't exist in practice:

- Both C libraries available for powerpc64 define the macro: glibc
  and musl (include/elf.h). uClibc-ng only supports 32-bit powerpc.
- In Buildroot, ltrace isn't even available on powerpc64:
  BR2_PACKAGE_LTRACE_ARCH_SUPPORTS only lists BR2_powerpc.
- The PowerPC backend already relies on the same macro:
  sysdeps/linux-gnu/ppc/plt.c uses it under #ifdef and otherwise does
  assert(!lte->arch.elfv2_abi). So ELFv2 without the macro was never
  supported, and the guard just follows what plt.c does.

On ELFv1 (big-endian powerpc64), st_other is 0, so the offset is 0
anyway.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
