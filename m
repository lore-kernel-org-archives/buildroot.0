Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDE9606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k0Q+Je22
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE72840B38;
	Fri, 11 Dec 2026 13:01:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZrSN4dYtIbMC; Fri, 11 Dec 2026 13:01:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFAD740AE3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796994074;
	b=tET7LD+S+ZNpC2nc5XjFO8qAQgerdgNaC0VORkmS+YXJy7OidDCcoL+uVVF/UfCbSSCb
	 zs7Qjus5EVR6Ddc71Q/Vw/QE9n/BPRgRYJZnjAUcRPVXABLlcIt7lLhgShTUwxXFvq5df
	 KR2FCLypjW+ABencfdhGNcbMiuykF2WnfHSHlRmakYwyfb2zi431FjGgMDwr1w0s7cZC9
	 sGaExUGAO2fcFHs4Ag8zWvmtfgT6xOx/Ipampyhb90Pp+8Cvg9BmfVYMidgJ7/EaJGLZG
	 4UrxiCs63uLJHNmZszaLJFhIoVDXeiXq+cSWZahKHuyz8cO9vezX6kYV1H3xxjJMz0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=QmmnPSlL36za6hFxFUH9sgYyZ1a6joW5v12lc64jhuA=;
	b=iO+bBk7rOsddN1aJrbXvPBBOftXnUL1o1LP8O0GXWE63JR9AnL77sjlfeZEJ8RRlpZyF
	 ++LWmMcSJxNw13HNzTuA+JFMs44WoWLPcO0Fe4U7I0jUSE8XtwGdPJi+9jOfAKmsDGXyB
	 rdwORgVxqlfglOKPDt1V7lfNYVxPFnY7dep2eRU6fiq60s8iciQvkajip0tD1ShAlW4W2
	 jpvpnxWAOnngpOblXyPVD5+15lzZF8Em3Qebqk9AAbfsM+Lf3nAFFu29v/ekVSV2gYIX4
	 IilZgu3EeRJwZ7W2Acs9ynFreaV/lw1rxxg4kCamjM562jQ7Tq91R4KCyU9PRBt2yvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796994074;
	bh=QmmnPSlL36za6hFxFUH9sgYyZ1a6joW5v12lc64jhuA=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=k0Q+Je22glBLImUlGdaNLS9zd9eIKGjJfA9LAt3XnQwpYJ9KPIlV1D7lIp7//EsBn
	 Km3STwv/AG0GKCxIT9+CrijZFPqNtHAo1mFKsWRJQPXHGR0JO4Pu0BniyiV5r2yIX4
	 SVlX98vu6WiJ6YAYyMoz89oz6TBaeXs7TmNthb4N72acxkYNoEi6aA9IEdvP0P7JmE
	 6wGvLHONtY22Qb+ot/cXFdgcHB4dNqiXeS7cAg0JpBZbvpxvcCMw9GRiAw7ErURA+Z
	 6t/VrgVtmJCNf/20X8O3qrsF/fPzD0Rx1PBGahGXJ1vYi42wfUNaaNF4jyEypfM2pr
	 Lniw9jFntIkKw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFAD740AE3;
	Fri, 11 Dec 2026 13:01:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B57D6AF2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A7B7660AD6
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gMOakQBWHusm for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:01:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77D0360AAF
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52c; helo=mail-ed1-x52c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77D0360AAF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:01:10 +0000 (UTC)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so1041263a12.0
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 05:01:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796994068; x=1797598868;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qTv+UtLhDGqv4rmuhx3gV6Ek6MrI33NS5ZknQOwFXN8=;
 b=CxaTQvYRsoD4N1zk31kxUuCG8nhD+/CaTR1Zk1DG6HHBXKK63ERV7+2ECKClNPqAnk
 Y5n7r7o6mKSvt+vxairh22Gng098Cgta6AaPSSXRlRWz3GF+M9VnDj6hbTm2aje+2Hm6
 Smg7DB7PAJA86I7tydGPm1w4ISdHBlu8hp9K86KcU4OOV6qBZqIx8POWgQHxXgKvJMBd
 HCdt2GdHJMs/YhDOwUDFhwZrC/nDdumebwocpl1GZWS5YMmSoehbXqmBGoRY/HcCdtHe
 r8pypwuQo4oKfrFbvvyEIRpxDTjBa3dzsmrD2WliCiREqb1CLPhPiDFrNVlormiINyBO
 ZI8g==
X-Forwarded-Encrypted: i=1;
 AL+hErFYiZyK0HHKsLA2yZGP42xHIPld2q2waYppT0wMfjg/N5npZITe69TARtbEmdx7K4l8CenTbItqKnQ=@buildroot.org
X-Gm-Message-State: AB4q+uEt1rpS7EOPuqbpBPOio/zPFj6gIJmVBVM4NzpAbDftG/NGfqPx
 1r1vWSkLx9FzuWLF9TWh4LT8FPKwP2pNbj6UI6bRJMojWtLQKedJajtVfwaP7g==
X-Gm-Gg: AZFdTZeZOWFRmqWeTIbxDpbeSaweWuaF2Lbjtr4PC9ASmofvFfP5Y9OKPv4C5nty2Ch
 nY1pWXv2kj3I4GewMqZAylqAsRDCWE35BsqMo01E3RxA9rjy9oW7/+Eo8OC4Wtt7TL3dt7zJia7
 xg2r5hbwXNU7+lDnTLkY64Hia7Y/PEENNrn35WUj9LCQSFJenaKGxWH91K+YhBxcN4oddOGe/tG
 Qrn/ImkKy7AO2dS5q6YrgXvMUrxD04nAQJ1S1YExi+izZ77VeG9axY+32uFrltTvG8NO6mmsYbl
 9mMuF44aN4F6on7ryZpa1S3Is7q3azRAxtOh4jlKEykOftgepT6BBs3pmbc2PhhqdJTy39+tAvl
 5NPBZpoIxAwYFDTES6ByjFOpB2LwEurJ6MJPrXpuEMoJK9RDTQSXZpwbFRenOCvcH1mV/3xbLWD
 WB4BvBlJCvNe6KWVooS9rtOokJW4gB+/FHzuq1gSeNn5NToepIZttvGaTp29CfM4D3gTUZOndtT
 CgGQqiWEk9A7xqrhq3p071Ky5B/SQEfu/uuXhhAyd/42aKf7TvEb+vf43zP2MXntwQwzJfFr/RE
 MARrrkpW/E31qvFLcit/+fH0VC0WipwzGXMneCKtryI8606607ZvybJQLGFloKyJKke62mqQ0pn
 THcJVaPFY
X-Received: by 2002:a05:6402:241b:b0:6bc:772e:d2b1 with SMTP id
 4fb4d7f45d1cf-6c16c6c621bmr1425430a12.18.1796994068020; 
 Fri, 11 Dec 2026 05:01:08 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c160a381d9sm676527a12.24.2026.12.11.05.01.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:01:07 -0800 (PST)
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Fri, 11 Dec 2026 14:01:06 +0100
Message-Id: <20261211130106.1049718-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CABvxksxyUPqs4oHuzePcKkF+XDzpC_WVr4ee-7u=cfarvoBfkg@mail.gmail.com>
References: <20260311092713.17598-1-chakrabortyshubham66@gmail.com>
 <ahvQc8ZxTUgP4HvY@windsurf>
 <CABvxksxyUPqs4oHuzePcKkF+XDzpC_WVr4ee-7u=cfarvoBfkg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v4] package/which: fix getopt prototype for
 GCC 15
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
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham, Thomas,

On Mon, Jun 1, 2026 at 5:41 PM Shubham Chakraborty
<chakrabortyshubham66@gmail.com> wrote:
>
> Upon further investigation, I found out that patching the source c file is
> not the only way to resolve this build error.
> The issue can also be fixed by passing a compiler flag to set the C
> standard version to gnu17:
> WHICH_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -std=gnu17"

The autobuilders hit this now, e.g.:

https://autobuild.buildroot.org/results/ce5f6d2371132f7044abb37bc86794afcf07c167

(20 failures since 2026-06-13). It needs GCC 15 *and* musl: which's
getopt.h only uses the full getopt() prototype when __GNU_LIBRARY__ is
defined, which glibc and uClibc-ng do, but musl does not. That is why
it couldn't be reproduced with the other toolchains. utils/test-pkg
with BR2_PACKAGE_WHICH=y fails on bootlin-x86-64-musl and passes on
the other default toolchains. It started with commit a75b8623f551
("package/gcc: switch to GCC 15.x as the default").

Since Shubham's fix was posted upstream on 2026-05-31:

https://lists.gnu.org/archive/html/which-bugs/2026-05/msg00003.html

I think the source patch is preferable to -std=gnu17. As there was no
v5 yet, I've just sent one, keeping Shubham as the author, with that
Upstream: link and the Fixes: trailer:

[PATCH v5] package/which: fix getopt prototype for GCC 15

Shubham, I hope that's OK with you.

Regards,
Yegor

(Reply drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
