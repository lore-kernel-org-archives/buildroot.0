Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71113606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 12:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RifULoaW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4885481FB7;
	Thu, 10 Dec 2026 12:00:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pk9GOzOXBY-p; Thu, 10 Dec 2026 12:00:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F42781F14
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796904057;
	b=bFocmZCQUHTSl4sqRwmf6AgHdOkRVv5CZKcoHI2AZeWuBeR/YbNfCimfoRrVxwhRVu4u
	 7HjruwaZYvt7ggnvIQrTVE8jvjzx5P6sRAah9YBZDsdka1Iu2j3aRIr4/SqUUYg+FMijE
	 mBVctCrLBSQSiqrbFnWPi2NAXdVk5GjJOBX8VkMY2T2D5KPNKH5uloAsEh7tdQJ7+1Nse
	 LPOxtXFQVKqTg+hQHpNpag634WwKh/NooK6KvrWwNo+GVRhg8jsNKTNOY2XV/WWXAG2B6
	 cXAaVTTJNSw19NcYT8K9klBSzpzaep2xcj8syJDhWN3ddUmE5cgb4L1XG3uQYSlVmAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904057;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=i5gOijAICfI2+Vp+TG3g1zjKHzc/geMj1vgqsJd8DKQ=;
	b=R64AW2ocMHFK7qt3s5Bz4Qp8s2pWgMD+fXkvqkBIdLRnLFaiJJOkSpmlEJFbLUJC8iSa
	 QO1v47dwtGs95Wd14qblqXXxfnvDuIfE76cFlXApssgUKbksqT1o9JBVStr8LqySoeVgj
	 Lot3/vu4OlNhuBEJErTR9LSfEnTk4VPXEfeKI0CCOPYHd/geWR9NwejYuvhMhApe4Z0Xf
	 xpwlKjhu5LWZAADAt+Fojy5sJA+kI0Vnx/ilead94iplfSfsPEo5qIZtNlr5JLiQqiOXA
	 0ZMYcNk3tZj3xeulGVh0fVtConOnM1B2h9EQwN097B5phr4sVsuHo3iyp1CaIAgyGVg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796904057;
	bh=i5gOijAICfI2+Vp+TG3g1zjKHzc/geMj1vgqsJd8DKQ=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=RifULoaWfP6S3zoQbjsyeQOiQ7xiTVOr5FVFRTQ8Ssm4UVlhn7oiJhA4idBJLSeUh
	 Z3O2aLlUE0N4Bm1dy/lLie1IrI74PkaDPdEqpPfrhEwdnY/PvYUWvt+bvOoHg7xsas
	 +2gBLUS3dVd00vscbewAml/VXqVIhgerqVQbMFHhwcuQyK8gwr/aXog8U1HIulJjmd
	 sk+cRHemzpOejojMiJnc+pj+AKTEpjFsu4Ly3H0Fb2PN1GgOxMA+T2LVlk3ObZPpxF
	 NxfPily0uGBPj2zg+gqs3KtuXbGPftMKiXIjXMk8qtaU2KpwkM29W4a+d75T45BNCK
	 hStUOs1Yan1hA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6F42781F14;
	Thu, 10 Dec 2026 12:00:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1FDA325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:00:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 933EE405D0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:00:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8S_SIwrRMfGy for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 12:00:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AFA3A40071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFA3A40071
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:00:52 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 1D0522C82159;
 Thu, 10 Dec 2026 13:00:51 +0100 (CET)
Message-ID: <bf95da98-acae-43b0-9c8f-30ba5902db99@bubu1.eu>
Date: Thu, 10 Dec 2026 13:00:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
References: <20261210113940.112571-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261210113940.112571-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/sudo: explicitly set rundir
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:39, Fiona Klute via buildroot wrote:
> From: "Fiona Klute (othermo GmbH)"<fiona.klute@gmx.de>
> 
> If rundir is not set, sudo probes various host directories at
> configure time [1], making configuration depend on the build host. If
> none of the probed directories exist (e.g. due to sandboxing) rundir
> is set to "no", and the build fails because logsrvd is enabled (by
> default), but _PATH_SUDO_LOGSRVD_PID is only defined if rundir is not
> "no":
> 
> ./logsrvd_conf.c: In function 'logsrvd_conf_alloc':
> ./logsrvd_conf.c:1624:38: error: '_PATH_SUDO_LOGSRVD_PID' undeclared (first use in this function)
>   1624 |     config->server.pid_file = strdup(_PATH_SUDO_LOGSRVD_PID);
>        |                                      ^~~~~~~~~~~~~~~~~~~~~~
> ./logsrvd_conf.c:1624:38: note: each undeclared identifier is reported only once for each function it appears in
> 
> Explicitly set rundir to the default if /var/run were found, which is
> the default run dir in Buildroot. The autodetection has existed since
> --with-rundir was introduced in [2] (v1.8.10), the potential issue
> with _PATH_SUDO_LOGSRVD_PID since it was introduced in [3] (v1.9.0).
> 
> [1]https://github.com/sudo-project/sudo/blob/v1.9.17p2/m4/sudo.m4#L132
> [2]https://github.com/sudo-project/sudo/commit/ 
> aeb5ceead815559ccfd4106646e8f5c9718b2f16
> [3]https://github.com/sudo-project/sudo/commit/ 
> f908ddd1bf4dc343826b1dc04fdddc02e5f06538
> 
> Signed-off-by: Fiona Klute (othermo GmbH)<fiona.klute@gmx.de>
> ---

Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
