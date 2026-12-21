Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC60A606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 20:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MHT3L4y4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74A58605F3;
	Mon, 21 Dec 2026 20:12:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ogO9WXBgR_FZ; Mon, 21 Dec 2026 20:12:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A532E60603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797883921;
	b=NE8XP3YLz31ZGkHTIubmS/GZTJuWiwsOSx9RsHo19VHSQs0pHaATZnG4hRgY+bG+dRXC
	 jA3CRqA6rvYOh7jLtUxTnxwbvNHQF+N7pKx12uPCBWWb0Euzuf9Bf9Nhoh41CHiS9eYEL
	 +jbST9E1MnSaCmAOu6o632ZkTnVHlVI8JE/+PeFu18F2K/VY7M+D5SBkgvL1JxfrupFkS
	 zQ0UZf1r2HW2v2vw6HZ4a4bkFyqVL5X1bkgshEDftULFJbUl10VXr8whNOx9CK1RnQczy
	 xdtXoYNTaCzS+K54nYsVBGfI89QOpuQn2tqOOBo6MjG5G74w04BaV6ZRubWuXSqK7tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 To:References:Content-Language:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=UoODXl3KyLUnICQdIr27Jfo9q6CBLF1ZEsOPCyTg8nY=;
	b=m45T7+fEPOzC8yww9M/+tQVVB1BRXS2oQxv/cliZbDZ3HzTuX89lHKWxJWoduczE25nJ
	 dtGaHrssdRUE6VfzY/41usFVXezis0lDD8yr05vD5TdWPzGNKxVAY5bDexZYHxBmTNowI
	 4Y5sqHS4SRA4DgC21QYFYrP7mMz1BCz/eNU0oE4GIhJ+PiqHdwoIH7KNkEeGF4VmRbKCa
	 hsyIctEM8PiocEliUI92jcn63RTJMWK2B7MmRKCvS4/bOdMu1+csgDIgxnffGOYgs4BKr
	 6S387uXFmXiFT62YmN0vc3Y/EkReQsoZ9yUNrJnnDxEKb9QF1WtJpWdAxESOr9+uNSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797883921;
	bh=UoODXl3KyLUnICQdIr27Jfo9q6CBLF1ZEsOPCyTg8nY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=MHT3L4y4AMmK4e9/WdlD4wQO9NNHPlegj5v2szDs98+3FUoDvFV8CwKV1S/PBA+JV
	 hsV2BCxzRLlYzozHthBoRSwuxYatM7tAwb0hTai6xEOkbXYdmk14aZk1RH8CdjnPmS
	 8O27KGFxQHb0IOIIifh/b1WZt9eU3xCQaaHmcIX1qA6lLUbT5xio5lt86k7m/eFn/Y
	 BRcOBLmJbZ3DpXNDpz9zEiSw3W3VPv/nX3UTPZ5LY5AJoxrpseZRwtSgfDvX0GOsl1
	 b4VFr5Yut80ez/Hey0Dp8Djn6SaM+kpI6T4SNRwr8m/J6v+4TgxD25+NY96dfMd0Se
	 EkjzaqKVppaiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A532E60603;
	Mon, 21 Dec 2026 20:12:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6945125C
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:12:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5AD9F605F3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:12:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2DIRPN86aHYI for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 20:11:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 39DFA60603
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39DFA60603
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 20:11:58 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso949145e9.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 12:11:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797883916; x=1798488716;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jriJSGHWIglHSEv4eYOKiILA3/JBWCIYRflx9cQhW8M=;
 b=0d9HaAtmq2UNbjqCKfJLQadIoLQG8jQrr0m6ILTSuAV4yaVFwOKhNfwZXe7jlEclur
 RZ9GxAx1lVRpWp/6lYBGRuGbwLh0wX+bO7076VoJGcC69x1uegrh9oVGAGIs1nCUkZnp
 RC4WpBi7c/rUPqhblHJXwUm9B5/vHU52Zb5d3TuuqavQV0RbauHQnC3CycitRqRJO/0r
 FRc5+XcZZDAmv3ZS71hAXeQ+qTYo6qdjVnJ+J4Xbo7XXssBPMfCacCYsBmlT2X9h85nd
 AUF2gj16jBFcPtAA62k/L5fGljJ9BeuXKfSgJVxjl8o5CxEK+ldfifbpO/spmdqkzDxH
 3bJA==
X-Forwarded-Encrypted: i=1;
 AL+hErEhaqU4s2kL2DvPrKg4KfA+cWUZ8UmlUqh08VrTo2DRwGu8WbIl3lif7ZkJmGBBOh6rVbTbCS5fBNI=@buildroot.org
X-Gm-Message-State: AB4q+uEvGAPLXh3Vb4atBluScasy5W05hXPgFzeydxXl8L09o09Bm9B4
 x16opOpr/RpopcGW3g9hl6GUgT7kyp1BJjI0onYBF/JUQjvom6B/MwYtJSu5fPHh53/BfTYSyl7
 aiQMf
X-Gm-Gg: AZFdTZffbS5t7uHodUbUN/K7r7l/h/aQvpzAc1k8OWvrnjMCjc7TdC0Zta2gaNTSxTK
 cX1tsdxp69aJqxM1hFbYyc1p0bJMMaIsa21L+n1Yq09WxLlwQnDCcIkelHSBqjgYXsmoruDVF9n
 iTPTTl/Ji4+rtsBteUCYbc7uUWD0RcZJdEEV+XPsX7Ic3tGGHtnflRsokIwYa6wfsLLPZT/7U3r
 CrDqYjEG6E7wjerJsjPg/r1hvZlte+D29ENUVlVpVanv6F4JGHT7DEQuw70kaWSIaQUejZe8aJ1
 EBxFcVSO8zzKxcBsVkRRGRNWZREJNYAdI/Pe5Wqyi/Gv2uaGd8xQTQRSxCUkZJ4Rqs6sRyusHVv
 kqxAsAST8LZPH66pC+m0Fy1YoXx7XLUbWddF+dZKG5uxkpFVBrcmrcyICkIjnRO7O9BN5UYFNnx
 KzsqMSy5TJXUxXJ5Z/hhdJlzWWqYfktZXokR+TMOTo3knFI2GPWrCt+g+Kz+BVGM7jwT7RsNmnE
 Qqi9inpkyoq+RD16mlleHFjPAbTiV+OfhrZEMnLSjpuijfgDs255fR3rv1SJONMABVKOmfUBalJ
 CtODydaqQzASVU38dQ697FroUEm5B7hk5MXPtNa0unF/11wXmkwBjFdMzHx62BBS7SsWB6JbwnX
 99zdaigyafRdeGI0h4sdyozaZlPdmEsaxqbs=
X-Received: by 2002:a05:600c:348e:b0:4bd:b783:56d8 with SMTP id
 5b1f17b1804b1-4bdb7835866mr98884355e9.26.1797883915591; 
 Mon, 21 Dec 2026 12:11:55 -0800 (PST)
Received: from ?IPV6:2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a?
 ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm237827425e9.3.2026.12.21.12.11.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 12:11:55 -0800 (PST)
Message-ID: <1ddde038-1dd1-45ed-a806-14c90c9aa120@mind.be>
Date: Mon, 21 Dec 2026 21:11:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julien Olivain <ju.o@free.fr>, buildroot@buildroot.org
References: <20261220210712.230470-1-ju.o@free.fr>
Content-Language: en-US
In-Reply-To: <20261220210712.230470-1-ju.o@free.fr>
Subject: Re: [Buildroot] [PATCH 1/1] configs/*_dev_defconfig: remove
 defconfigs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Julien,

On 20/12/26 22:07, Julien Olivain via buildroot wrote:
> The following *_dev_defconfig are selecting many development packages:
>
> at91sam9x5ek_dev_defconfig
> at91sam9x5ek_mmc_dev_defconfig
> atmel_sama5d27_som1_ek_mmc_dev_defconfig
> atmel_sama5d2_xplained_mmc_dev_defconfig
> atmel_sama5d3_xplained_dev_defconfig
> atmel_sama5d3_xplained_mmc_dev_defconfig
> atmel_sama5d4_xplained_dev_defconfig
> atmel_sama5d4_xplained_mmc_dev_defconfig
> microchip_sam9x60ek_mmc_dev_defconfig
> microchip_sama5d27_wlsom1_ek_mmc_dev_defconfig
> microchip_sama5d2_icp_mmc_dev_defconfig
> microchip_sama7g5ek_mmc_dev_defconfig
>
> Quoting the Buildroot manual [1] about defconfigs: "No specific
> package should be selected: the configuration should be as minimal
> as possible".
>
> Also, those defconfigs did not received updates in the past years and
> are all using end-of-life kernels (ranging from 4.19 to 5.15).
>
> All those defconfigs still have their "minimal" counterpart, without
> "dev_" in their name, with the exception of
> atmel_sama5d27_som1_ek_mmc_dev_defconfig
>
> This commit removes all those "dev" defconfigs.
>
> [1] https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11/docs/manual/adding-board-support.adoc?plain=1#L14-17
>
> Signed-off-by: Julien Olivain <ju.o@free.fr>
Acked-by: Titouan Christophe <titouan.christophe@mind.be>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
