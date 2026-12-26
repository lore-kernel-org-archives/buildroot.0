Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8D7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 02:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DT/l71sk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P7D3AXkV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E5A5480B97;
	Sat, 26 Dec 2026 02:25:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C3R9NOPa5lct; Sat, 26 Dec 2026 02:25:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 20A6980C92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798251929;
	b=hP7GVIIWEcMHDauWJHf9DiXB3CkUzLXqLnXFqMMmx4jcfLsLG+7/eQ5klQtu84cJEwjp
	 uvA0amiccnKAxq1Lc0GLJklg0M34p+iZAIWSFmH4n7dNAI5puYSJKF146iY6FFpkEsQzy
	 W+00qg365f1OA2Lhen6sOwDO40YdKxLpAgQ13Vk+aslRrkA3RXAQJ+Knd/pJ7vU0ArguN
	 49EOQ6VcriJPGB/4S4gZvpywLAZVotoE1ZhJEs4IgusCNm1hNTbIi7Jy2Ph336wrjOiOg
	 E4DPKUOdUEp0jtmOeCv7L7huUAX3SdQ0tkZfrDDJUy3o7ul/xVns6e/UoF1q8jMyPRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798251929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=I0PwcXBrQW2clu3fCJ0rAGS+orznKPFM/x9rF4ZB12Q=;
	b=VvGCOuoE58WLcnGKBZSR/F9m9ix0zCN5KkYAabYPHgdfq+/DSSh6w4DsSXEk2QhkCduh
	 +l563jTHy/3dOytgQ57jha93E3SgP44OA/NOzyx4CfmsquAPOfyX0RmzcyCUQZkMVKwjj
	 2F6TDLByl07KkhbDxw+nkP5xFv6pm/oXCT/ww/jwQRo2JcEi/cDkReDIAl5lukUHfGTqA
	 cOY1BqDDoqvc+8AAzrllg3It7DUnSa27edAdhjPUPKd2rN8z2Y4xfL0SJkOaE1hcdPowu
	 FhGVg5IzjYFJi9vfh5e4p4s8VongtvTtF/peyxi2p8cBo5v3ryGsgjgC/7uHLx/jX7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798251929;
	bh=I0PwcXBrQW2clu3fCJ0rAGS+orznKPFM/x9rF4ZB12Q=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DT/l71skrGxuXQ8KBwKUU0t1FDfSmvdImsmQn3u6b28ldZQWsj69PrZG28R7PggfN
	 fgv4QDu4m+mIHPogbbHebfgzF2QfxVwxJa+YuD5F4bCIsOuXFzvkMGm/kBlCDjDUuE
	 wC2b2C7trMGGopRE9rGKHPkOf7UgP7Yo/9HpsxaTlgrFyyg+hmT1cfSZ8LQBvmPv9B
	 kUsWz75v2rGGWmYnE90677mxcODP/0loT67MAEfJuIvjoZ16aO3Mr9cRvjL/9Grz8g
	 M+BBWD9zi8CWgfnvtU+8wlZjW92KhZbbwWTYatTD16BL0tL+DGEU/DNYCXzpqRT/YB
	 PsJtGgLoyvZaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20A6980C92;
	Sat, 26 Dec 2026 02:25:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FDBE6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:25:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 15AC740048
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:25:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHD1e_DBsskF for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 02:25:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7821A40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52a; helo=mail-pg1-x52a.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=P7D3AXkV
Received: from mail-pg1-x52a.google.com (mail-pg1-x52a.google.com
 [IPv6:2607:f8b0:4864:20::52a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7821A40042
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:25:26 +0000 (UTC)
Received: by mail-pg1-x52a.google.com with SMTP id
 41be03b00d2f7-ce1a838a5b6so2229268a12.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798251925; x=1798856725; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dzml3bKAvirybHTfqiGQivp7v+ufGrW/VT9zaBzhilw=;
 b=P7D3AXkVBwrAWRbHfJijsjfkzINFrgq8TPqp9/V1YtaxzpWxAlZyq4gexK4xqZJTNM
 rkMwp+NLJUqaFAn/NV8ot+g7nfJviTnWB2mjduGto1TS4/uO2h6vtM6rKTMr/2kzGPw6
 /3+rGydRssf+dbyKSoKkAuV5bI0Pr0PlW/lRuU+Rn5KoRkLC/feEMrPUx99Ybz/5baSZ
 pTUJdqcWnmSML/Hg7bb4lJKQwEXZRLjWMrXbd7Bzfq7QyNTQoZpdzkKHxCYPeFr97eFQ
 60/JIYtHBcXYECYhpE2auozfh/fU01Dvc1YsLqxGlSYLZKbv029s3iOuNe/NBajeJ62B
 9hrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798251925; x=1798856725;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Dzml3bKAvirybHTfqiGQivp7v+ufGrW/VT9zaBzhilw=;
 b=GSN532sWO7qKLphts5SFrwJdWTx74SBk0lKcFGKY0dmeTNq4VRHMd07Fw2jc2O/9C5
 hNdNRGRvTt2YcQRupvPuGEacsi+cAFbQ4FlclrbXzzSc8s8jJaTUnqkSAGJMaDTIMgPC
 rHeITk6LFP64zD2goXaRzP1PZMXptD9T+8lQ5HrVoi74+VoGrexWalp3Ht5gX3pVRqhw
 vQ9WSkit0nVJ8LR5ksSxybJBO3UePMpZTgcs1OuQ6kuJBHBa8VZ8M5Bm7XOmbDGZQuE1
 cumgyOgwYEMUTVFJLfU61uuilc8v4J/zYYC72tQH+PiZ7yyEofSpksoaNCRXm6HfrFiu
 i90A==
X-Gm-Message-State: AB4q+uED50NCzln+a9Rw+mUjpPGY9yuHO/Kk0r2u4eI3K8pnIMDdX0X9
 ZMi/UfmJjN5v7YLyesR49zhXqt54hS9bVDxhKtjnovE2L0gm3jlKRE4LwuUgXQ==
X-Gm-Gg: AZFdTZfnS9W9oTCr9oJ0Rz8jKxd4h+ms/eQ413mBml1J/Tfjq+fBuUuZLkPgACVA8a7
 lpWELKMyVEk/XW73ViJClDBuzmTP/NFWSgb7B26qn4tcWs+AuEdzxq+0Ue1mkC9ZeBPqNvEauMx
 8GpBngbni8JDvs5IGzl98+gwVFx+DJ0e8OvdVVnQH++6pdwfss8cIHrZOoZwV5R0WAzB1gkg52d
 xLXZhNgwMMQ0NEOpox4B4aGpYoYaEK2kru+m171eSBM+Q1vLpSaKdgxmxDU5lghV4VMz6AxGE0p
 ie25l0KtqV1VTvkOFCyytipDaNzaYQ7X6wnicJuFgcPYhf3JDgblr2Zx/c/rb14jpkCLgvEiVzD
 VJlF7rMfsRPLnmzq2X6QOLPe04o4i+yVFx8lUQtFCM5Q6sgI5kouICrfg8tTAYv0PkKvTdbR7lg
 RhQvWXu1TGY4Xji5JOByV2fvV1DFtliLNToPL+Wnc9KlFe2GEFruS8/mHDS0v+ECUZkZ95mTr45
 bc5C9aVOKKUFEfflDo4iPyFrFR+WiSLvqEscfLiGvrBzrBY++feLWeryJL/NOcgoKRNnndiVspx
 ohcfINfV/5k75CwdkJ5DUwj2BnyvnBUzkgEGFtEQO29GfkwERYI=
X-Received: by 2002:a05:6a20:431d:b0:428:72fd:63e6 with SMTP id
 adf61e73a8af0-430dabee75cmr12944592637.4.1798251925489; 
 Fri, 25 Dec 2026 18:25:25 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4761c4dbesm591432a12.5.2026.12.25.18.25.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 18:25:25 -0800 (PST)
Date: Sat, 26 Dec 2026 10:25:22 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Message-ID: <ay8lknOHLHec6fwM@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay6cOoD6FssHbHyA@windsurf>
References: <ay5jbRv2cZc4CZ01@example.org> <ay5_IITq1vDuLv5a@example.org>
 <ay6cOoD6FssHbHyA@windsurf>
Subject: Re: [Buildroot] [PATCH v2] package/xterm: fix tgetent cross-compile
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 17:40:41 +0100, Thomas Petazzoni wrote:
> However, please add a Fixes: tag that points to the Buildroot commit
> that introduced the issue.

Sorry for the noise. Turns out this only hits our downstream tree, where
we enable ncurses termlib for ROS2. It doesn't reproduce on upstream
master.

Sent the fix to xterm upstream.
Please drop v1 and v2. Thanks for the review.

Jeffy
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
