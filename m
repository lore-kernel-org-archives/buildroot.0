Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C837E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gta5pRhq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MwAjGVpZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B95D60B4B;
	Wed, 23 Dec 2026 11:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2ZB28l9UIcE; Wed, 23 Dec 2026 11:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EF10660B1B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024255;
	b=dHMGuJA/JopFwTR0JjFS3WK5h/0pTvQW0J1raRPnBSQL/VJdx5qKmmyPYo42yJyPC5iB
	 YWpcaAU7FcO8W+UOHcMdgerISie35l5hBITrM8H57RLk2VyVVcD3i2bNu1/tPVgg2DBaM
	 8tM2BRN7mDvEECwnZFaaQeOBDzmiE8Fhxsg3Wwc+82jDyjB31lmh/DPwlDzYuVs/yXubd
	 gHzx7/debRfbvSj2IS+mb9UVQzyXE2hDlZA6OLwAoKSuWPhIwWOk0CItwN6TWSaRJBI40
	 oZyWDrV14igBIWoKASRtwEwTK6+iZvE8l3rgGVNCMc+tThMZdFIZvAEgZavkuwYQppA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024255;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uCRSa1NU82S/vS/yIGj35F/gjVBPsIZLIh1tOYvJp3o=;
	b=JApR02HM7HVRC8qJ27QbiWuRzGa6F8IWnNJjCfG7i6UsyXUJFICPuLV1k1UAhVUrTEuZ
	 6GVfXOdzl1B2wPd5eFEWmMLstoLEjZPuIYRHbnmK3L/Jv4hWakoTnSXYRI+K7UH7z9TNp
	 ls3iurR/NYHesXOTFdxycjVeXjSZ+6xMw1qgiepwmOJmPvRDkGT0CftmUs8vKmfnjfcCx
	 hD/1ULNaMnjQ4VGjxV3Q+8vTRpeHpPyNeMXvbC/xTwjuiphVQ34xSM1yvbNJC4H3iO8HD
	 1gzOJ+PnUMMZJedp2Tz7hMUYuda0s3pvqGSTVG7rhQCzKT1UYcxrK6HF6g+ogDV25ng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024255;
	bh=uCRSa1NU82S/vS/yIGj35F/gjVBPsIZLIh1tOYvJp3o=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gta5pRhq46ha2Pa3Uc+G37gwkb+c1wo58qjT99XxIwP8d4yJEpY0YUksiylHmeypA
	 YzNP/JnFT9fhyt3mtylsqVv4WGePX40nItPuLLmxfEo9yqM3zPFPkBHQGlblqQLREA
	 C5IBxMHqrH33fa65IOpoE6c6rZjelChKgLFQXNSwBdLHsgXnVkM8S1BeOi/AabKwqG
	 ne4paQmP8pn62A4ZQcDGwCjXn3i8haAIuDAbsy2uIIuZxScbtC8eG4iVXF4mF9MCYm
	 svqTJlhhpmpePhcFWBD7/1fM4YhmhB9Oeq4Fc5mQd6jnJ5a5yXZ8A+X3+lYDKKheyH
	 LaavVjCkAxyMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF10660B1B;
	Wed, 23 Dec 2026 11:10:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E4EA75
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0FC4F401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XOxd2wHy-y9E for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 36FE040120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MwAjGVpZ
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 36FE040120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:10:48 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKF6xTVoeV5J9gKF6xEaBo; Wed, 23 Dec 2026 12:10:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024248; bh=9UegI+QlIlSbsumHTTHICvCmqRoqs9q4Kk8HTj3spf8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=MwAjGVpZ1Y2lOybqlAFAt5lSitwq1VB0ZjD/JC03KSwZ35Ub9g+k/FW9XYDKoy3Kl
 bQjfa1Y7+XIuMGu5Opx3NrGuiSThUHuvI6F0M4iL3XMpspTUnWaVYCQ9u/Is+b1Ngk
 w2ubB+egKMMGMx33s9CdW0Err29i3BVi2fliyToZFDFH9yIVaGbuviFxJ4raL8IHjT
 guAxxIJGl+Z6nlwFyQeS86bn2Nrs0IgqOq4t9XzC+5Vl+9xpgeyALMdsrNtuCSVec2
 S2WzbdXZsqGpHOstcvnNaGr4chsu1BgjJy9Qfxs2Ljbiib2m3K3+LrvU77T9uFth5z
 ow9Ytjk2vs0KQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Philippe Nunes <nunes.philippe@free.fr>
Cc: buildroot@buildroot.org,
	Vincent Jardin <vjardin@free.fr>
Date: Wed, 23 Dec 2026 12:10:48 +0100
Message-ID: <20261223111048.1771349-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260707161000.629475-4-nunes.philippe@free.fr>
References: <20260701121937.346945-1-nunes.philippe@free.fr>
 <20260707161000.629475-1-nunes.philippe@free.fr>
 <20260707161000.629475-4-nunes.philippe@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHgT4dltVOUJGTl3/vP9zAwX3u/YPWCeX8rjMBkV4oW0WJ//sglRRjtmxlKoDFLf6J1X99mpdBE4vfUOTfHqtMS3Y9kRM3WW8aXOpXTIgT+tTs3Nx/+u
 p7SQqqZfBNlag76GsVBe+IdJh+xzjn/vdd1SR0CavMu9NIQSl1HdcoIRanLejcmj3HyUdwUd0ksE5IZSI3qgwm/iW/SCxkQqo4q9q0wYfl/A1HzZwH+i4dfH
 T0mExjiDe8WpI5+H5vpQDldNKOjv+lsNJ2ere6iq55ovyZmHo6KS2jpcONVMqaH0
Subject: Re: [Buildroot] [PATCH v2 3/3] package/qoriq-rcw-c: new package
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

> +HOST_QORIQ_RCW_C_DEPENDENCIES = host-libqoriq-rcw

I checked host-qoriq-rcw-c-show-recursive-depends. It goes through
host-libqoriq-rcw to host-mcpp, which is missing from the series
available on Patchwork. I could not complete the CLI build without 1/3.

> +	  (LS1028, LS1088, LS2088, LX2160). Avoids pulling in host
> +	  Python (the host-qoriq-rcw package wraps NXP's rcw.py Python
> +	  reference).

The dependency list also includes host-python3 via Meson. Could you
clarify that the installed CLI runs without a Python interpreter? That
distinction matters for users looking at build dependencies.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
