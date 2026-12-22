Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0378E606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W+JecDRZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/QwvydU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD24B80DC7;
	Tue, 22 Dec 2026 18:36:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vOxKHJUdOFYe; Tue, 22 Dec 2026 18:36:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CCB8D80E67
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964591;
	b=B7Xqs0HErI2Y/NP8OeYWvZmNLsxv3z4vOAfI3Ebf/mU4Vz/ES2t9Lo/CoQxP452XTY6q
	 N2g8pAGZ1a22G5u7oDcCHguismdyOaH6YXcILGHgYYwDPQYBntPJoGMJgPcHHBO5Vb6qY
	 cJG5SWtjLf+IlczRpvS/Y/xf/Szoa0TmdRmaFkHedKnx5VLjxVwJ8wnaoLmGhc0pVLiAi
	 P//KsFRJKr8thX/EnoTK/FTunudzmaXE08NpA8Gdf+CaBbEXiTFXV5pdWAvMRmihrsKgZ
	 h1QNSGcVQeVGne0v+J/03QZ8AKPpfKLpy1AKn+bHwsBsTbu8qaDJ3rL1vGtIe2t/3nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=6Ca3WPBAgkK4JF8bJax3NUXwGGyYG8gyYXTeo3duj8c=;
	b=TjwCYNYuvpclc7gKImhDdPONyo5ICtLNBuTLU+74kfBVP0pBNH+W7GeS7s1nBsAomXje
	 liHtcPdUozvTOVmBJh5mdd7zNFSjBgrMLdR5+/f9d2Sd70gShlTfw6Nk9iaFwFAbeNIqA
	 S5/sPW/zsQ6ZVlwg9XNXiDtyIfU4uTOVxESei7JfGMYCD3NXILX5MRol8Omjd1Ibm/k+s
	 1ojVE4w+9zl0rOUY9Gsb1tFe7gY6RdAzkHb1XP0EZ+LyajtIMvEoMuAN4l5YDLNmltElY
	 OYpKKHtHgZmnJ9chdGKj3DWtfFOL+68l8tt0TKMJWJwiucUwgTRvIf0m6wLOAyCjbdQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964591;
	bh=6Ca3WPBAgkK4JF8bJax3NUXwGGyYG8gyYXTeo3duj8c=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W+JecDRZ17aBD/QPQqa5H5fHtT3B9AmXiGBVGl2yxu+nw9rBE9irRNFOxFldutr1D
	 DjVaZVgq1UVbz+1V/MtrDb/ZlHCAeCNWiZh1PYz/abqmAy6YmH6RjLCKp5cn6cCrf4
	 xBd3A2gyLRUjiJsInkVDMAZUl1hC4C23zfY2gol2zzUKCEwZbE3kjQniMfgjonWfaF
	 Q8OAGK3+XMzkr38PqCMWrv+cBusvT4G/rmXAO4teLLjyjCjl6UlUVW4KsBaSEAyGQ1
	 PES9jT/aoctJo/qSdgso4uzjb4sh0OTo+xhH3dahX4r1XbEGiuv0p0qQVe56dZZEMH
	 RPjzmmU7lLDCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CCB8D80E67;
	Tue, 22 Dec 2026 18:36:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D44B35E
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:36:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A71D60A81
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:36:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HwEZ0rDwisFc for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:36:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B86DE60821
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=o/QwvydU
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B86DE60821
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:36:26 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso1096842a12.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 10:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797964585; x=1798569385; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hLBA57VNBBXs0pmdrQwHml6/HrxWUUjixJLBWNR+vQY=;
 b=o/QwvydUQ4Xb4PljujWipz/HFmEYBCWYAnnx4dvmnIh1Dzy3CZpjuU3kcYVqt7AY8E
 4wl2eL+WypvXFYC23ACx9V8zPUjMMNiaKX8zCZotwmrxZcvxbN0hmYf/H+PdajN0GmqD
 JD9k5bvkmRcnVtBAAbP+sQdFlJZIa6bG0IoXISP8UuZmldjkpBeRXkoRYFbhNlbOh15l
 GhNjqFmGvY7uo0Xvl0+6/gvyGKZChMfidqsIXR0TLzZF2Yr99drCdCHHxFJ/LFP/y6Kd
 gyITUXoUYIpM9OgyQydiaIgy4d4KCBCDI1KpreFCgecQvseDCMg6ihIRe3p8Nj0EYyH4
 TbNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797964585; x=1798569385;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hLBA57VNBBXs0pmdrQwHml6/HrxWUUjixJLBWNR+vQY=;
 b=TUhzwcso7bw7wypqM0TYoKbNeavErV/KTyYPjDHXqrxbCqzeFAk0WyY/r0ANV2eMDu
 bvFW/zKsoURA8Fs2RfojtgNPYxm3w+VPrgQa8hzrLW/qafJFEHVCZLeHj8DBZAwqGBzj
 2C5X5ufq7w0v/q7aoSnQUPxh5KLwncOtExIDhTxPoMX9MFnLFdZWwVsASPyOGDDpuNyp
 aj3H/sBt4+GnzZ6RrmCKugWR2grlwVSZOKe67nBNg+MJ5GNXQB1mnOf6n/en91fI2bvW
 y2rztcFyePFvaTw2BGX6+M4SBoFVNJ72/Qh6FCUKjFvh/uKfILx1fVUDew3E8i6fWtXc
 wTXA==
X-Gm-Message-State: AB4q+uFJhXcNk2x9np6VYjGHuE9HCzmlDeHdvmXC0NJkP85g3k71MR3Q
 SjtT22kn8KDbOcftubdI9KHZCeDodm0aNOwjVExtuAWLewshigmpqSqIuVR2+1xq2MNKfz0rr89
 ZBETPbxxLv8JCQ465uDkzMnNnWjx3Z/x1i2vj0wtvIA==
X-Gm-Gg: AZFdTZevXJS0/ERldJoiiQq4dPnKZ9Z0RtnE2Gq9HPeLSdfWyo6JAX/eM3+T+7tGw8w
 aFR7av+Xi62WnNivn1E2sDq7JgPSC686sU1p55k/sSo3fuNAHVKQIc3EqwP+lSTUefL6NMpiZLM
 onP9hYGFk6dWVbfIOxG8XHCcGa1FVS5HF521KxGiHTuyz2F50pEioSjlcaMpaEzIBqYCP6GV8ME
 9PipHJgVhKiHI3M5Iha1aSM74PJXPPjIDyYrKjGSIQYEpv3s6SOXnVonXmMpRNjy6/dxECxLhqM
 iQmNWy/WmJYQlukyokbdFLQQFj0B7iz+6987SxbwB/eA9aMKgdK307PdC5LEf31Rn2jp7IYfNfG
 A5JJrOgqAgA3zguvFZCpTJoh9MI0FQZdQi330ZqLPjaMMMtLc0VMuXG+XPkSvXVSRx9fDW37WQS
 vgw6NGKVmEQ/Xlkg==
X-Received: by 2002:a05:6402:428f:b0:6b8:7803:30ad with SMTP id
 4fb4d7f45d1cf-6d2ffabbd88mr1751190a12.16.1797964585194; Tue, 22 Dec 2026
 10:36:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222112648.51769-1-janne.m.heikkinen@gmail.com>
 <179796083024.785364.8010967747370298705@benettiengineering.com>
In-Reply-To: <179796083024.785364.8010967747370298705@benettiengineering.com>
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Date: Tue, 22 Dec 2026 20:36:13 +0200
X-Gm-Features: Aa3M54pss4-LM4lrcilXwqVbN-W8h4Y7DV8bQlceNE1hgw0V3aYj5gkOLALlODQ
Message-ID: <CAMEJZcEmuTWOqnhaqm1YQ_uyDzds4iT9ksqfLqcAxAKvra9grg@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============3539128827818356677=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3539128827818356677==
Content-Type: multipart/alternative; boundary="0000000000006b5a1806633d40c1"

--0000000000006b5a1806633d40c1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 7:34=E2=80=AFPM Giulio Benetti <
giulio.benetti@benettiengineering.com> wrote:

>
> With those three fixes, ne10 1.2.1-br1 built successfully with the
> Bootlin AArch64 glibc toolchain.
>

I fixed those three things and sent new patch set using git.

These globs also installed libNE10_test.so and libNE10_test.so.10 with
> NE10_BUILD_UNIT_TEST=3DOFF. Could you use libNE10.so* in both places? I
> verified in a clean build that this keeps the test library out of
> staging and target.
>

I have to look into this more carefully later. NE10_BUILD_UNIT_TEST=3DON
builds actual
unit test applications which are not added automatically to staging and
target.

BR,

Janne Heikkinne

--0000000000006b5a1806633d40c1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, Dec 22, 2026 at 7:34=E2=80=AFPM G=
iulio Benetti &lt;<a href=3D"mailto:giulio.benetti@benettiengineering.com">=
giulio.benetti@benettiengineering.com</a>&gt; wrote:</div><div class=3D"gma=
il_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">
<br>
With those three fixes, ne10 1.2.1-br1 built successfully with the<br>
Bootlin AArch64 glibc toolchain.<br></blockquote><div><br></div><div>I fixe=
d those three things and sent new patch set using git.=C2=A0</div><div><br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex"><div>
These globs also installed libNE10_test.so and libNE10_test.so.10 with<br>
NE10_BUILD_UNIT_TEST=3DOFF. Could you use libNE10.so* in both places? I<br>
verified in a clean build that this keeps the test library out of<br>stagin=
g and target.</div></blockquote><div><br></div><div>I have to look into thi=
s more carefully later. NE10_BUILD_UNIT_TEST=3DON builds actual<br></div><d=
iv>unit test applications which are not added automatically to staging and =
target.</div><div><br></div><div>BR,<br><br></div><div>Janne Heikkinne=C2=
=A0</div></div></div>

--0000000000006b5a1806633d40c1--

--===============3539128827818356677==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3539128827818356677==--
