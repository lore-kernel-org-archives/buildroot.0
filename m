Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138F2606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PuP25fLt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XAzOJ093
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7BF960A9E;
	Tue, 22 Dec 2026 18:39:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jpHfLSwqXdPC; Tue, 22 Dec 2026 18:39:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0BF5E60AC2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964756;
	b=A7yXJUEWeJEjkYsAyR+ar62GAfgjAYy9Sa3kHL/RvPZa3EhWq8VEqHF5HFKcDqLngEt7
	 I5+HtoIXhvZJqiUSjuPIcFXu5U3v92MLIgBbOi7g6uKbFi+MzXdyXQJ/6ZQmOQ6Xpw/Yr
	 heqGBRaqoWMG6Nmt/h99Qzv3dq8+nA2zY6idQMk5f0djQeP2vXXxV4d9LVDjd5bnH3Zgw
	 ZmzC7KHdt9Uk/LIRuqQwZae3vBPH4/RiPPehYJzoE7+3ZDoPg5q1cdxbWrvKVBznjZsiQ
	 hnQDxy8G7ciiRu82p/Z9xHZtijyHXROnT01yZ0Sjbl8/KbQMn6ufPglxfcP1acVunNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OCBecBxGRVNj6rwYcGgTMgF3nEDJkMufJ22W7y934tY=;
	b=Iox7C7KX91A/KLl68EULNVKxnKrsI95/wZO3f4XFMFUJEyzLr14d4cmI+V6Nh8Cq2QHw
	 advM3szQlQRphZFF5O+1gDtIEsEeG+tF4zd4EgVoBjlqfcpi98JY3Uu7WHEQIU2Ocb9w0
	 9sJyFmiGNOdnwY7YfiHaC9O5STNIBLbI+k81zeITFy7I2r9p/mAPy59wCdYh8Vpk7atKT
	 bMnvteCEk3+nnO+EtwFlZjObIbQFUfoA8ncbmf0KojJQF1mfLySTKM47QdMqlZB6xE926
	 yqZWtRxWwlgKV7//xrTVsYvCoimzh/+hOLaN6IS0eDBUxSW1AosgMrdKIOXMDHuVicg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964756;
	bh=OCBecBxGRVNj6rwYcGgTMgF3nEDJkMufJ22W7y934tY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PuP25fLtzLXcN/DFg3045NjD08EiM6AeAdMiGiTRTILeB4SCX1UR4hg0/H/VHDKcK
	 U0he50QcdmNoDSfgxFAsME3GFJtIVVW9zGnXkn1YevD5H0ONfou97SKY5m7Vlx9PM5
	 XMa7v61ZoqymS1uaRkoxvUMHCU6rYfQf+ngL2uaXOFqsbObK53tYX2EiWOAGL9Rcfd
	 kofbPbmuJ9+UoaO15ow+Dfj95jhtCWVwv9z8xTnarpw8I7zgjd9eqg4Sl0md5RfW25
	 VpU8RuoRqqwyyouOUzchMmA90oItV0Od/HIzxApQy4O3OnerNWa7Y0p4Q7p1oe8rZk
	 PIlP3qT/mpbNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BF5E60AC2;
	Tue, 22 Dec 2026 18:39:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 95116105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7B97A40198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id omJQ_Cuj4M7o for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8D93940098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XAzOJ093
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8D93940098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4lQxAW3j83fQg4lQxTXFr; Tue, 22 Dec 2026 19:39:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964748; bh=TaJY0mTIezCBb8J4+W8byYj5Et0fVWmlEZC/QwCZ1VQ=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XAzOJ093fz0KfXELYHWa+NmDO2Aq99MlEglDopmy/emaieS/3iIwTRolR5dTVDIQn
 MMEB2bevl71dRygKLqxC6OgCE4/ZNE4aqQ+/YTYZFU6He4feFU3phrXbB/w1u5l0Pm
 Cgvqy+kkabdch4Ut7Zs3pl2F/N0ZtYCpHgk3nWS9zDK6wT0Zc26bibNMA8cC0Kl0tl
 byzSF3uwemJemjXS5nDN7BPeLJEAr1eCkzZkzW2YA1T0GivzfUM1sRp4ttaDdR8OXD
 o9AqM05oT+KLxNB4F1umUxmk/zp/Erl0PDy/t/8eblHM8WnxqJ/Bq+kNGBs9MrOCKP
 bC3Csyh7D339Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: mooz@blockos.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:08 +0100
Message-ID: <179796467252.2252777.3816752829599715360@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260422143243.214664-1-mooz@blockos.org>
References: <20260422143243.214664-1-mooz@blockos.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPkrppHylGPKY8JGGP5aPzPtZx5r+zkWzwnUQdk0sWWfPiET9jFgHrW0Fe9AOsxRfnYvgu6dT0qDnpkQzqmT0+17XpEPWUytik9E6/IOKfDS/bH+0RlE
 DDuvNlEWUVQLk3pjTjOoHFEhr4MeQC3SjLp2eq9Lrb6eracwipqa8sujk4ETTUybZm8/7AJzlGKOibAjjEUBBb73Gl9Jh7Y9IRXHuxdFF7AaBikbnSfguVqC
 X05y+aR3u66ZBD7d65MXeg==
Subject: Re: [Buildroot] [PATCH 1/1] package/python-portalocker: new package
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

> +sha256  a50570fa3b3102a42d7babb0569238b0b3c0aedce0063c8e4d65060dfd3f7293  portalocker-3.2.0/LICENSE
> +sha256  1a6cc9434cfd4a373630949c8807ab6c30f4783ad2024151eea755f0766ecc03  portalocker-3.2.0/PKG-INFO

I ran python-portalocker-legal-info and got "ERROR: No hash found for
LICENSE". The package infrastructure strips the archive directory.
Please use LICENSE as the filename here. I verified the digest itself is
correct. The PKG-INFO hash can be dropped.

> +        target=worker, args=(str(lock.filename), queue)

The submitted QEMU test passed, including both lock attempts.
run(filename) reads the global lock here. Please pass filename to the
worker directly, allow more than one second for process startup under
emulation and join the process after terminating it. flake8 also reports
F401, E302, W293, E271 and E275 in the sample.

> +            'False [Errno 11] Resource temporarily unavailable',

Could the worker catch the expected lock exception and report a stable
result instead of matching the entire libc error message? Unexpected
exceptions should fail the test.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
