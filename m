Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6B1606A32D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 11:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=drQwPb5I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEAAA40AC1;
	Tue, 15 Dec 2026 11:02:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOD4-EaN1f5f; Tue, 15 Dec 2026 11:02:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24E2E40A8B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797332536;
	b=YQsjigR/6jqJDjJWFlbwvi0ndNgZtrGk/455dUsA9EihXEqpwpYVZ4+swEnSJvCVrU1R
	 wQq25eKPBSDqJ5yv1j7ykAD8890ELfYrsf50RxbBAoT8BO9lfJOwdg4FxUxC6cNVwuNp+
	 8CwHcS4TV+bDye3fnjLbKO8r9MYN/oKVD1jeNhlzqCR0m+4MQz/3QfB+XWlqKuSi/LKc9
	 oXnr7bSQla8CkoEqcnzr5AIy+mxJHd2LKojsZHK0lkTkBXGGvDxJC2Rgh/SuCZ6aybcjk
	 Reu/dydGywEmzw4mJzrpZ2apKYjh5Il67+rTvEzSFCB3tLa063WcQRIe1GXpHHll/TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797332536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=s2s1BL6VxTsP0HC4ypXIBnbUwxvRimdtZqQo/B6us7s=;
	b=GBbKqMMuQZnWSMcoMtMElW3GBXO2GaJb9EdBL8fRhf/sFnPeVAWx+JLZc76XE73mFYGk
	 21g0NGaxppIsEgdL9FXMJZXlBqnnPcDs0L17Zq9UBsZp3x2RAdIsALTHZnXH8l5OpKUva
	 VeRm+sK0lXN1yzshybJrMkIpYT3J7K8G02hZLoLzdOfuYPGbynxZP3BLgD58aBeUr6Rtw
	 IRJqjuJRmypi2EbU1utsZausRwa0WIUsZFNR5Ymo1peqP9IgrYIt+GwHeZkPJk/k6tOEM
	 YpGwcZkSLlSplKTZj5YL/1vBzsWvggL7Q1ppexJ0LKWMaoRiJ6eKUPsGix9Yl6eWsjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797332536;
	bh=s2s1BL6VxTsP0HC4ypXIBnbUwxvRimdtZqQo/B6us7s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=drQwPb5IDXO9mdzub6IjsoprAuJTx106bbgRFFTsXhvZkyxhfkzUILWkE6YtvmbYs
	 NTMIfMXZMbR5AA/tswdDR9yxJct9aEpYrCGP0ydTBvxXHasCwFd4Tlk+Kg9OV9Y/vO
	 6XBjxfwC5SDLU4kYpKUMi8LNvxcYpEwhi1lfaVXveKbGgvMIqW4rZczR04+ZJePENU
	 IZ54MlT9lHzzQpSV7llwOhjoWe2vs1HxV9aVSTNOMcFcQvC215OkjZ+p9+2JtZ3fVk
	 HGgEfhJdAxwwgT9wi+rxWxxR49i/iKgHYvobsYsW93pTI4KVD9zcOxzFNQDo43OqBO
	 9pJg0Ur3WSVNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24E2E40A8B;
	Tue, 15 Dec 2026 11:02:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F284D3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 11:02:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1090340A8B
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 11:02:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HRsqGi2ywt2B for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 11:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 88A2340627
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.18;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88A2340627
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 11:02:13 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797332531; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:g3i2EyYMOx6UFENPdJ8/zVDX5xsB
 un1vubmXg4PtERi8BLaaKEI5keXqUn0mbF0DOJIkVXn43GBukwqht8wvR1WicFCcead1qqZ3al6
 mJv7jMDtjEK59zRDg9FdCkla1nTPDWZCIcVBTdwei54J+TUbSWNGhU7IdrvMeP2FRsz02/DFN0z
 Ji2ZrYn90kdBv67JERpDFob4Xb3uy2Fuopy3yJDD96gNZ3fI0EabDhIvMCUlGRId6LXQc+XoYWn
 eIJ00tSOxFgrEimPkSf/GAqrvNVsyl7yfsHDgS8LukqA0CURdx66DL3zulpS82F6jwGR688pYeB
 h3C56OGpr1Oc/g==;
Message-Instance: m=1; h=sha256: bgCoExSZrTcutec2zvvlc9ThFzlgMz1kwkEZnnK+bDU=:
 F/FOJH9lifpRc9pe8RNxnwB7NehDUIXx6LgnnBCcma0=, sha512:
 X/X1LLDVLYvbdTgwrvjFFKDk/SiMaN9nq610dhszBhbdzB38/35JIFjzI+zOwQnrp1QponKY7YIA0lLIZa5l/g==:
 XZWZZC/4v5GRFQ6BdOyIJ0/6QLY4AzfYNvENh8lrvHm97duQw18Sla1sujGU7PWU7KlsOKjDU3jZW5Q67Wt2gw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mqs4Z-1y86Ov3wSP-00ePKO; Tue, 15
 Dec 2026 12:02:09 +0100
Message-ID: <61534ce8-4aef-415c-b427-60750a2a73fa@gmx.de>
Date: Tue, 15 Dec 2026 12:02:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org
Cc: Etienne Carriere <etienne.carriere@foss.st.com>
References: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261215102454.119390-1-angelo.compagnucci@gmail.com>
X-Provags-ID: V03:K1:0gxrcUwTPtX+VB8RmjcvhJcnipeg3qzY/GBSLCq55expO/zZMpa
 srsveeiwFthwCKIvmScVnZLEu9X7w+R3pKdo8E6e2iQ/fySi5N8bCI41TT5U19vq2jUlOxT
 MluqH5qWxltKuzP6oV04GkwotLgXsm/+i+PCJw7yz4Lsq5pcus3VVPmj/crY12P+fbHN/Qy
 MBN4lBXZvGsanWnHOqjSw==
UI-OutboundReport: notjunk:1;M01:P0:ybQybX1L/B4=;xL45S+xb27bowQWPrt/P5npnc+M
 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
Subject: Re: [Buildroot] [PATCH v2] package/optee-client: fix the
 S30tee-supplicant stop
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 15.12.26 um 11:24 schrieb Angelo Compagnucci:
> tee-supplicant is started with -d, so it forks by itself and nobody
> writes the PID file. Stop always fails:
> 
>    Stopping tee-supplicant: FAIL
> 
> Run it in the foreground and let start-stop-daemon create the PID
> file.
> 
> -d also made start wait until the TEE device was open. This is not
> needed: the kernel holds the requests of user space clients until
> tee-supplicant runs.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v1 -> v2:
> - stop: drop the wait loop, remove the PID file like the other
>    scripts do

The wait loop was actually correct. Without it the stop function might 
remove the PID file and return before the daemon has actually 
terminated, and that will likely lead to problems on restart (starting 
the new instance before the old one is gone).

The return status of start-stop-daemon -K/--stop only says if the signal 
was sent successfully, in practice the same as "did the target process 
exist?" The debianutils version has a --retry feature to wait for stop, 
but Busybox doesn't implement it.

Best regards,
Fiona

>   package/optee-client/S30tee-supplicant | 9 ++++++---
>   1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/package/optee-client/S30tee-supplicant b/package/optee-client/S30tee-supplicant
> index 8a605dbe5f..ec7987505b 100644
> --- a/package/optee-client/S30tee-supplicant
> +++ b/package/optee-client/S30tee-supplicant
> @@ -3,12 +3,14 @@
>   DAEMON="tee-supplicant"
>   PIDFILE="/var/run/$DAEMON.pid"
>   
> -DAEMON_ARGS="-d /dev/teepriv0"
> +DAEMON_ARGS="/dev/teepriv0"
>   
> +# tee-supplicant does not create a pidfile, so run it in the foreground
> +# and use "--make-pidfile" to instruct start-stop-daemon to create one.
>   start() {
>   	printf 'Starting %s: ' "$DAEMON"
>   	# shellcheck disable=SC2086 # we need the word splitting
> -	start-stop-daemon -S -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON" \
> +	start-stop-daemon -S -q -b -m -p "$PIDFILE" -x "/usr/sbin/$DAEMON" \
>   		-- $DAEMON_ARGS
>   	status=$?
>   	if [ "$status" -eq 0 ]; then
> @@ -21,9 +23,10 @@ start() {
>   
>   stop() {
>   	printf 'Stopping %s: ' "$DAEMON"
> -	start-stop-daemon -K -q -p "$PIDFILE"
> +	start-stop-daemon -K -q -p "$PIDFILE" -x "/usr/sbin/$DAEMON"
>   	status=$?
>   	if [ "$status" -eq 0 ]; then
> +		rm -f "$PIDFILE"
>   		echo "OK"
>   	else
>   		echo "FAIL"
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
