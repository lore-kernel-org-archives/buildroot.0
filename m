Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7336F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T+jroRRe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pazjIzfi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E94E80F58;
	Wed, 23 Dec 2026 12:44:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5q82be6oDguL; Wed, 23 Dec 2026 12:44:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43E2080F35
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798029893;
	b=jCN8/CPoxS9tdfX3yR3d67og3YsO8deVoWMDSFFW7ENDNGgm8pggPjeIs8kRss/chcrj
	 mP3hxhxuN5k2dJtmaY4TQkMUHJnU3avMlN4vk3guqT8QE4VnhvRE8BBWWKNfd/4CRhygG
	 UiMvrzqBVnWRDy8ZZehhV6A/q/gUKHA+ViXA0gzQ50+oXuibparuSU2OCuHFiF6v/v4Aa
	 4PaVy0+KF/ls9y3Acs5WDBpmRncVWjEWG+qeCN33pPQAQ3gJZhXCG0FgqKpET6LnP4Nf4
	 svDLel+cRw+Y1IHwzJWSdIH9c0v6ZU3ItRRdNNf1UO/HlAe/Y3pS7uUkNWtmQ1ICxlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798029893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=f6U/1RjMW/DfF3pPrsl1MuxMAgPinNGvrt0yFzavEH0=;
	b=sFbzC/dfyDVHAhoCVW/eWA9zAWMR0Y4NTBDxnPOB9/iZ1S/kr1Er7VKBnmmBNRV3C+b3
	 z5/W4yGxIMhpCx24o1itJWmF3i54onv8sUxqYv+kbmwTKXLs1h/0xuoIUSF4QsTvNJ1be
	 GRQZFQW3d6LtWeubcLZZAIdKLXNqqCFUzC87mwKF/QhFVt4pt2UEXc3IlQ38ovvs56AYb
	 +180Eylvc7zBj5Vk2beadGb4nCfekQBmYJiPSqWhUSEsfDViFbiDc33y//HKDUnkMyobR
	 NMMAeg8WlaNsT9Pv8Vg/YJDEjzku+J1MAefaq0/eK9X/1a1oeoV3+LwMuUAnRcqVHTg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pazjIzfi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798029893;
	bh=f6U/1RjMW/DfF3pPrsl1MuxMAgPinNGvrt0yFzavEH0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T+jroRReFGJ9FykCcgjou+tnhlQ5EfSMaFi592pvPxv61UpTjkd75VZ5qGxyfMSdi
	 iCkuGOcP6TTntYCnU7BsaIt2kd6liANa5BvOuDo+isaNHBFVrsHtNpXesibULAdjzf
	 gwEuM3dKL94ngMYMRglPLdY6tdjBZXMQ1PaWOUy3w8lP3jvXbiqXW3Spgp5xIYVLFp
	 pPrsH4gTWBz3wfnCJl3aoxpN4vpM2AIrYT0vxXT6HyCwaBgni5TYZLmWNFq16AXCtb
	 NbsWvxeLXYjc+D97HIddrsbV1ZPMh5P7B5n4SHVRfRGyd5w3iFSS81x7x12Z/YiH9O
	 cIswIpbmTWqwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43E2080F35;
	Wed, 23 Dec 2026 12:44:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CCB952A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:44:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BE37D80F35
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:44:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mRGK-TjSnzhN for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:44:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E13BD80F33
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=flaviu.nistor@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pazjIzfi
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E13BD80F33
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:44:50 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso17158645e9.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798029889; x=1798634689; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TrWUeP0/jvF7svJvWVqhHZW++RoHAKRDNQLtliypJ+E=;
 b=pazjIzfiPhg0nCMi/M6fkkXUFQ9lGJFneLip/BdUnMnNuDYftUsUaC1xaxJPB1xH3f
 xtxtul9lR+WrSpowV3CumAecXfqFVtNi9Dm/9EI/8AsEUshtV2tW6InHxbJD3r7OgBEA
 Qi/0AuhuhB72dumZdJX7yh/15NWmLsidaUrOKrRGqakK3FU7L+jhGdGyJ6U4U1ABzrg4
 D51wpKRr56w1bDao6So+G4aXP8Kw+g54t43HZB/bkES6tylWdMfLCb89turyrCz7cXyg
 D/3JNfLxbdkyGrAWU5oxkE6kZzJv3PcWvdzawp1s0iD+9+d4md2bBKkAkk2JJcFJEf5h
 iJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798029889; x=1798634689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TrWUeP0/jvF7svJvWVqhHZW++RoHAKRDNQLtliypJ+E=;
 b=JmuRSq+CCpegvEHaAGZW6BjITo7CUKYI69pZJ5nnFrZICfCMAdfEGLZksLT+C/4cf6
 XorygLPkd8441+a4aaE7nxPCwIQsneY763iBahqxkg++NW86OGHPhKd6ywr+ltYp+u6c
 YsyXxL/+AwBybgtC7E9VcZLAxAcyN8iRSYJVgguxRjIwN347Bq+1CL9IMHL8dbRnwDh/
 5f+ehNBpMoQTxC8Zx58rcqLatkfBpuaLhbts/IBKKp8AewZVHCGVDT0hios3Gc6LA8/K
 LIOC10N6u3UVSqH9x4icTN0gkP0rca52/apOvhZmww5rO5QcrEuIeUJPQGRhvhUYlgOG
 2yYg==
X-Gm-Message-State: AB4q+uEtPckE5wjt8p8/ZdI2EvjHLSUALi11wliINYHyumd//imsPd+N
 ZjLmNLme7qSpgcCx1rO2kK+Jy5WFcgfQFJpx27jtbAeM/SqjcRt/ICCGiioVJvZR
X-Gm-Gg: AZFdTZd4b2cBnl5poEFRP0/Vs1g59f3w6F4IqpPwUSuuzJSnGxdDnZbVjHzpSpSykgA
 8tI/v/jvCJ9bmZlHUZRmegWzbHfH2Bb4ZIQszJm2bJ1xtw70P9RBTh5m5s1hH45RKdGbHLhA0xL
 bRgqBtvWAVylra7drXjn8BbDm+7xO5dxxI+o28Ttu05rj+5bqF/hHuQrv7rWKu0Iz/tIXth/3pE
 br7Eh8pEuATqQVIjSBIm+6FOhNulJv23u6i5vc7SYHuDY7NCJdIxQiaGp4e1LnqfSurU9ohw8cA
 70ofDMdFcYm8GAvYJvdH+haS43FAZGDaqeRiVetUs0yvclfFyKypBtz8OzoSf0YdZ/YS9fxJJS5
 d5+sAbY8uwRf3j+X6gtnkCM6uMU9T5+NoqCISp3KnDTiaamOkB/OOHzpMMGVOnjxLV+VBDBcEle
 kpEkxFw7wT6oNCzavvpwwoFduSnw5qr3fHk3C/4xKk2FO7xMlUb1WylTRaStquaExug8M/5JDGf
 PHY81TmXZpa2m201MLV1RUB335gtL3WfBF8w1Z9X5cWG6MPShqJsZimjn27DYLZG1JKaZsWeWo7
 gNCcnhrbW1Cp0BWDWCwvphUzayEjllJ5jn1Pj39Wjk8cavJfoTl5YIcIyDf7vhduSoJD7kbVLvy
 eZ70jYQqo9hJWdPR3KIMd
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id
 5b1f17b1804b1-4bdcf8dba74mr102298995e9.27.1798029888574; 
 Wed, 23 Dec 2026 04:44:48 -0800 (PST)
Received: from home.. ([5.15.76.5]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdd83888d2sm51370975e9.4.2026.12.23.04.44.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:44:48 -0800 (PST)
From: Flaviu Nistor <flaviu.nistor@gmail.com>
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Flaviu Nistor <flaviu.nistor@gmail.com>
Date: Wed, 23 Dec 2026 14:44:44 +0200
Message-ID: <20261223124444.61276-1-flaviu.nistor@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179796467240.2252777.15273460478134153010@benettiengineering.com>
References: <179796467240.2252777.15273460478134153010@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2 1/1] utils/scanpypi: workaround for pypi
 project names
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 8:39 PM, Giulio Benetti wrote:
>Hi Flaviu,
>
>> +        buildroot_package_folder = os.path.join('package', self.buildroot_name)
>
>I tried this with a mocked PyPI endpoint. From the Buildroot root,
>smmap2 correctly resolved to smmap. From another working directory with
>the same python-smmap2.mk under the directory passed to -o, it still
>queried smmap2.
>
Hi Giulio,
I will fix this in a v3 and send it out.

>> +        mk_file = os.path.join(buildroot_package_folder, self.buildroot_name + '.mk')
>
>Could you use os.path.join(self.pkg_dir, self.buildroot_name + '.mk')
>here? The constructor already takes the output directory into account. A

Sure, I will add this also in v3.

>regression test covering both locations would be useful.
>
I will try to add it to v3, if not will send in a different patch later.

>Best regards
>Giulio

Thanks a lot for the feedback,
Flaviu
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
