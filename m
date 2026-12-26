Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1DF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Cgal/52Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kM7rB9fq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45BE640543;
	Sat, 26 Dec 2026 15:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3pXqfxhf12TI; Sat, 26 Dec 2026 15:43:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 737D44054F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299821;
	b=BM2QWYeVcXJybjUESv9GxxvloyhzC0bhwY5SLRF3l2oxa+AX1B9in9F46siQsLZsL+Hi
	 gp1gXEFvnsnKYIMEamxyqzCwJjCmgdbSkPqLFbR/8uZIPHJEMcSsJOd9KzN8ztyIXjbIt
	 7fUaU3j9Z3pQPxC2dawhEOhHNw9kCykhS0FclA/RqObw0/ehDmGEjRWfTbu5qK57Q9IA3
	 8a5QNmmNgiYHEJ7Cdh7yef3p6VhV5JzfwvWzfrUiW9fqCfSeHsDm3cOXOhxhjS7SIUDCa
	 nqEWwsMLpgHeVilYS9nV0nOm1MSus7mHznlYYnfPCJQRExTeJrlIHzEz05d1XxYpD6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Zyi9p5ZlWoKxCIEvUzyL9QonAt4e3inDXgRWrvNpYek=;
	b=irotFas99F6ut5adloTmAf3E9zbRBaB/ABLSZA+CtMIAaC5fYx+FR9MWT29R4IgjDljX
	 SvQZfzfqjlKBdXZ7IGW5gU/wYV+WjVMnl51jxxlj/MeAJaJSPdBbxalgclP/K5THGM/E3
	 9tgkyX/QVjD3A0p/k4M1dqSwM4ile7aENUhWsyNNAoGj+IC1Ony0++LUlnkoF0Ye1kwN7
	 q3cn5bhgSZ2xrmWRB6VPoJ16oR78N6bf6ucx+uMwkZg9JVxsHQeIVo0AdHE5xlM8lN/h7
	 gWx5i5jJAd2t41qaVhMvRgN/MD7smzU43VisvRqofqRqDa4YB1jD/X9KHpHTnKB1OMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299821;
	bh=Zyi9p5ZlWoKxCIEvUzyL9QonAt4e3inDXgRWrvNpYek=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Cgal/52ZVewWCoaYSZL0JFu4OiAGPZKrGzGCZkrM1ydcx6vJs6qzLIF1cWQ/33s/K
	 D/n3+IDXAYuSpcPKPQ6oMXBIxVq3hx5m7ijpLcklPeclKwYYmDyLoFbgIVtObzgvQ6
	 aPdKk3lRXP+J3rDXXWjFF1Skb9dWP1LDuez/6r4YJ8t8M7P0Mjex3jNJx/7IvrZ+tp
	 HeqlPSVTfXUZR4TUlLg04KZW4+8Hov4PMRTpb64KrfiK95utuV5H/teAjVzocXGtWz
	 VoVg9iu4Oz/PSkUoYOvvOrTuGM41d+1dyUU6A1Zun86+BW8lm/WMDD73qn5g28ABD/
	 UE59qieyXzOCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 737D44054F;
	Sat, 26 Dec 2026 15:43:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C41F322B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B5AE080C5D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBD1eGigTDbx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CCB8280A58
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kM7rB9fq
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CCB8280A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTvfxG93PbYILhTvgxhHvb; Sat, 26 Dec 2026 16:43:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299812; bh=oWJluqJ2FJPp7yUx+kJ5Xj2ULOzajNC5sPMG2YRsqio=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kM7rB9fqtyx0+hEEGGvXnTc6jHM9sggpLEUobtcneMG0EPmoNpJcU5Rj7OWKW0+Vo
 eBIz1dFcdGNwrHJNG3XnJ7g94nVJkRiFZoDTjR7KhSIJVzAvrUUU0DCmTaxdZbJbKw
 8MgM1eD647m1PZh2zYBt+7E/s+7nJfHGuSQGuBmpgOajJrXYJMVhgka+yNaFoOCsvv
 nx73syC4OLMV01r23/Ah/8pvVTjr+vCK8NYc1d/uIMyfaQO3QKs5uhom/BtUSQhbzi
 Yld/pOHP5vpUCsPx29M0xF9AHUlYTic++kcZqHCzZdlHHnuQ3mWTY5oAjJm9uKUhpb
 q2vUrl1MRuJrA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261030120402.3171912-2-angelo.compagnucci@gmail.com>
References: <20261030120402.3171912-1-angelo.compagnucci@gmail.com>
 <20261030120402.3171912-2-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:43:32 +0100
Message-ID: <179829981277.3125045.16082808015037499380@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEall8v9Gy4YZ1LScfCTfTd6J/nPolaKv8MDLXVYm6jztJVOz7Raxw1yIgNZQ0HJfqkR087fyqHQ6jILp/3zg/o8Sugt8+99GLFk1bWeNcTwUW0zMZkI
 gqeIgoytbLURZBLOflGRz+p4XkdwTa6QUARTQ41DoUreNYaKyhxOzxbnnRS9y/lTeH1S2mwO1GVNXnNhetcTWqbDgmfj9kueJThmg1CGjbKj/LtslCHG6Qun
 KMz95zsEFkq1UyllGmp3fee+l1x/1xAJx1MHmINlNVlb5g3idNKivZQbQ6Z6FIIX
Subject: Re: [Buildroot] [PATCH] package/mono-btls: new package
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +MONO_BTLS_DL_SUBDIR = mono

I tried enabling just Mono. That selected mono-btls and ca-certificates,
and both packages used the same 6.14.1 tarball. The hash symlink also
worked. Can you confirm that an HTTPS request with the target's default
trust store succeeds and that disabling mono-btls still leaves a usable
runtime?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
