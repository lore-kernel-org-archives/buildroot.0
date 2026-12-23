Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A034E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fbUughw0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mqEvQ0WR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B0E38111C;
	Wed, 23 Dec 2026 22:59:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEFH1uPEIeJZ; Wed, 23 Dec 2026 22:59:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A57A5810ED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066774;
	b=lE9W/sSQ6qqvCUxEuTXVwX0zmahtPbrmCefUWRsLzOoCLhBy0bVP0lRqS4Xtx2WE2NnR
	 8qZsNUd3/SSWWcXFCv9jam98N4c09aM6I3SanputA/Ti/Cqimp+yUBUjQ5QTfvjwy0J4o
	 1DGyEhre3POYG18MZNW77uSsW3JoWaJPhGvjQQFc/Kb/qumABT6SHtRORa0Zfe9esk21A
	 GybHKrh+ghJeA7lH1jsen4lmegSMzXJHsEi4636IExCuMf1He9pkDgdQCBLP28ELwYNkD
	 3UJ/WmpDbvpWYFu+AI+FdtKMIXtImyf1hcB5HQ1bzMImZfynw1ECSWDcFJAO9tY0Yvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=T5fVsbqKcOB85XY8S28zz/HKmjkdHeC5ABKuR+XnkOI=;
	b=A1R4vU2OleewIYTv0mxx9YPe87to7SZjJKEcHremKC7I22bNwKTp4agw76bNnwNMvdPC
	 iJ8hKmNeTno+ufnpN+rLa8IvOQjjKCWC+0HH+pJkOLmE3Hg1SS9FkQ3zos3a7VhFou3iX
	 oYPJEFh1U3ozkEZHfh6eUHE7uGvfc3Outd9/hjBr208Br/Vsz/FoPH5bwUXGkjLccgFzC
	 3GBS0nbCEmpFWXwYRxRUekM0sORvJhvCUasjmfIlIvfNt4FgSM+q6ukaTRZgJ0Eb3yK4U
	 ym9DlO2aHKHUfonYx/tvf096PPrftJ+CUiRjJJqv0oeacHVmOwjM8oa6rqUX3fHJWzg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mqEvQ0WR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066774;
	bh=T5fVsbqKcOB85XY8S28zz/HKmjkdHeC5ABKuR+XnkOI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fbUughw0nlhcGQWmY18W2WAg3Qbbboav9qkgMO+9+JCHF2ctrtn0BK+230KwIkMyl
	 +ub+A7yQ5GLXz3BOp0Gvy820zmyn6CMsU5JGUcQlJbIf0LlYJXsaxGgLNJzaUlaYoy
	 Zrldz0pXzvlufVZF6C5ydiDBr5e/zebJxVpLJZ6NKtPnSvVecfVl4tRTf0dh5XJYY6
	 H9Ff/CYfMvdbRTc7Q4Xde9qax3TfDQ+Z15ppSzyQ6o3LAf7nONG4kx/M4ruY6Z7vKs
	 XXWXndqSNlS7KnQw3HktR2WjWrmXdQOi1tofbO6NT2Npr3VxiUmppIvRPBtenLrPUT
	 WIjPVsyuhVHzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A57A5810ED;
	Wed, 23 Dec 2026 22:59:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4BEB6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B2A53810ED
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eciMBSvZxHak for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AA44080E0F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mqEvQ0WR
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AA44080E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIsxSi6gFSE1gVIuxPwpx; Wed, 23 Dec 2026 23:59:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066768; bh=FEuLhZFWzhZdY1Fahb+Vxp6xDvr82J2mA/khdHH3Ras=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mqEvQ0WRudYZ7dcvWbdFVN989COFbdjcQ23/gaOt9kxVnD3kwDbtYoZOeCbWijVYy
 00HmlVQ4kFRLLEECiqwtbXODCiSoYlwpfkn224DgX5exlkJKX20RYc+6/CH8/PnIGW
 VurEjXbX+gpu9wiSy0AJMs6NPnIUARM2aB5sQJEr/g+nuMLN5MlY/iKoCaWucDsY73
 PLLxnuWuyBQDl0zexBrnYM8BIRoOeLiDFMrx1qZAuQ1KBjc0rMaWk1bk0K9LxcjOuG
 8+z2oCeSwepXo2YPTu3jEf7FQFaPbGARio52LkdP7QcGmw02kIue7I/AbUeSqqys/P
 iJfM/pHyRG4Xw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250610122924.431830-6-roykollensvendsen@gmail.com>
References: <20250610122924.431830-1-roykollensvendsen@gmail.com>
 <20250610122924.431830-6-roykollensvendsen@gmail.com>
Message-ID: <179806676828.962175.2804657788279511370@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJOmI4qqvPsfPPSPxbYhd6DWl2JyV9PHCL77jRidrwOEZx82aGY9LvJKLecXF6Gg04NSqNC47ldI0GCYBv4MGcRxWL54J4NUWRPVtXPseKScvKRwiAAF
 MknD21z98wyFd/TtRCJNwGvAPQrPIi+xhsuuAEe9hDBenHzRn6lbkmxPZ0jXUXD+naTFADEHEYq2VLhdzgQRH1SBIx749OzheYJBXIV8vhjFVQ7wKS0gYQUH
 NB617TH9Wg+7NtNp3TiT1gcGDYR5WUMIXqf2xeym+/pwYSIso/jNCjwDX6xxrbU0
Subject: Re: [Buildroot] [PATCH 6/6] package/qt6/qt6speech: new package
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

Hi Roy,

> +# Hash from: https://download.qt.io/official_releases/qt/6.9/6.9.1/submodules/qtspeech-everywhere-src-6.9.1.tar.xz.sha256

I selected qt6speech on master 84265ac6d3. qt6speech-source requests
qtspeech-everywhere-src-6.12.1.tar.xz and stops with 'No hash found'.
Please refresh the source and license hashes against the current Qt
release and recheck the module options.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
