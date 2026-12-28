Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F744606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bJbvuGJq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0XWARzcQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 524AA808A6;
	Mon, 28 Dec 2026 09:01:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rz75PihJRDEW; Mon, 28 Dec 2026 09:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7173E807D2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448510;
	b=Lloq89OVzByypg2A2Xzfq/VhiJEuI1WxGti4pZaMcqhfyclVB2XXURkN4EeJgP8gfiZd
	 1xIsKkmQCNH31RzIKmVqsupkltDIgy9HwS/I41Hv44KBX52mFC6qSmAMSNEzHoUg9gSWh
	 RLxwPwnv+z09lKSRaSltyQvcp7kEIOcyeCqTBFMNuUhfgdcA+HonlGWyT1MIDbM4a1Efg
	 Kp+4uF3FHu1fKAlKk0M8yG4CMjHoj/KHSOdlCbJxATjkOHGdTFyy+Op7AjtUshdjjZfIW
	 EbeWyAvG08Gs/+b6mKIJqnX3Nk3RwHv1GYFQQE+wRTZBkDn91V3ZOL9lcJHSgufJdJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:
	 X-Mailman-Approved-At:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=10ndDLY6xSTdTpL0OBTeWoip9Uap8q+tW9H7FKRhb14=;
	b=q200lAdpxm4LvLkzd5x0UJReaMYIwTwbhRaZfiNpIRQMz0KA4Fgo0d59pW1TpEynJWBi
	 etnBUWj+IjG4+YaH/t2Y48QxW3IXFd17s32nu2LPOZwnRytg9sZX9Bc2+6104n2efj1yB
	 rKYShM/a7JOMmJZm6QAkmVxA/Vj2xM42Of8EOIyOZY/EZ61yvyh0z4m99t5Ow4zijAs07
	 x0pOHaqwU/K5W97G2/RfM5sYiE8J5yVOnv3dExvMlkQkCoD6KTJ0sA74pRcJdn4sK8CBW
	 UrYChd7aICK5uhqSj9JyY9FmoUdiJiMBgJ4W/0PInpUiSZSAz+Ck4Pn5lWEyAWcXwoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798448510;
	bh=10ndDLY6xSTdTpL0OBTeWoip9Uap8q+tW9H7FKRhb14=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bJbvuGJq6upTIeUXy86vhVOJH9JwN+gjz5RqbvGsXX0io5z5lkhlDuAK2uj6I3720
	 FB9lFBXufMgzaLnPKe2v8TXZPZsyj/JiJmDXbqZ5GxH+amHv1mE4nfWUscnE5oqmbL
	 I8us/7Ra9m3LumSt+aJdaBIKKogzJZrmvp13xRmQ7fOOfPx78uh4JQXajT03wGTzLV
	 vUMgeQq7nULMTmblv31qQefJCyJ3pT+s4jvxfakGIaEXnB3t/weggJcszfMnIzv/u6
	 /tqjWUwNOQo6FEVeKGFcXJN40J0ALg1slq8Q3/jnxU26+3XOeCqn92aOqyM1pxRrii
	 +vFppJhQ8cFDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7173E807D2;
	Mon, 28 Dec 2026 09:01:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 23FFA49E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 04:28:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A4E4400D0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 04:28:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NAOQCjYgeePZ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 04:28:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6FAF1400A9
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=0XWARzcQ
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6FAF1400A9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 04:28:47 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso372345e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798432126; x=1799036926; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h6KLmia86UsfUXYQqLNyz9K2FXARsvOzSy/LikrDON4=;
 b=0XWARzcQI4iMIqx1lMu/W58u9I4EPCMOsF0WAfyEe9OAnsC1IMrxqFk9wiHii7FZJe
 TPbuWwnDeR0xXsPZNH6tFnYJ4aTd7q1faC8RfLSaN8vy4xPFI1OXatY4XUzlZsphhy2R
 6mi4or0PG2a7z1N5WUerheWvGjtdz4F1LlUWYqjGDKH0VETmnNB9d2NdxdzCDnjLNTxF
 +lOatcv7UBCK2BrXtUZmDFF0z6JDpNVc3kHGkprYV0EP+Rb3fATFPqshDGuuQD1Ci8nA
 bao/U28SaXzNnIhaEijdQklMGlfdr4LKC4srOTVWNnnWlMFr+XF62rSJraRFDXsua18G
 ETtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798432126; x=1799036926;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h6KLmia86UsfUXYQqLNyz9K2FXARsvOzSy/LikrDON4=;
 b=qrFCh7eBL4APDgVLblq75RpTQ1cjKCU+IxdRPDYq5Z/AcXk7vyf77JGskzRB5XATwW
 CYS8Oayms7gsqGiLSwXeC5Ar/Y4gjhoWXG1OxedyxvzrT1ryLe+SQYeZ/zcLWBAlgEHV
 PLYte1fI932ytWMuwQnf0ft7fbmU4wJgNTaSaiIjpb9fNc1JJC5s2DTVuT994EW+8PqK
 zIBns2UNGpRXqjmsvVN7cNDmOQKgdtMFxhlGx83Lbi0IyUWkK+MfmVV9SD1ihcd7gpLf
 5M5HRRc+gZgDK/2hMXDuto0gbYSDbsgQvVs6Vc05dlYubn2kKu5jkU+DglOTIoWHRzpE
 mmhA==
X-Gm-Message-State: AB4q+uF3B2Bzh5on5RVN6VRBVFSJxgiCiFPaHFwDCpuxGwQYeHFZdblc
 8nVirLLxEp+7PhVmh7Z2E5fR4NDQIwiaMorVq58cwBS+EeC28oOFRm1oIxk3aO/X
X-Gm-Gg: AZFdTZfXzwjbMYlttc40FrYHzIEJYzeV9p/R+lmuvr/cycMLqy7zeNVlDUlvXWqYA4e
 3w833507ymEQTWVtyHDQ+32h8mRrMTghN/tZ/oJLUY4ebw8wCxwfL4EuHtRO6tnULDRripGRY2u
 gS3tA4ymo92zruXpkX8sDBIlDGZd9/10NAgJPPWzZAHAsrqEdkUwkBNnTUPX1dQ+G+pmFqyreAw
 AjYhB2LSwFGzSV+HTs9kZ5q7zUEF+0bez6R/NLQfpA3E3yC7R7h2F2j8KUpVxLOjZNxUvxgLz5V
 NKR2+fTvz2jmm0JR9EscJsnH3CnqWbWz0Ea3xYKhZ54LP6GVPT5EnzRWnwFHS8gI0LkejqysZqq
 CyuJY0YbseJXB3OnJ5WcKCo390rtPSdHOd6KWIm1BwvgS6vqZRD6iTLfygEJK+3h0eS4ZZ1YcCI
 rDETw4HiWpd9Bt78ZuZPDymjq/T1HDjPMp8tfCGvtAbdQHHglU0nkwGDzUakK96xwX0ela2TEn1
 1/p4uXGo0atBAmnWClRu1A9hq1RK8O1guUfWDburUZzzYOeavOxZZAQ/kKDgOSyxVliSi5NhNgG
 x4hB1fHcYyKEnuA1L3OKK8obA82MYjiqb0ofoqfhQc/hUco0XBB0GQ==
X-Received: by 2002:a05:600c:46c9:b0:4bd:d23e:5ad9 with SMTP id
 5b1f17b1804b1-4bdd23e5f27mr297111005e9.29.1798432124526; 
 Sun, 27 Dec 2026 20:28:44 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aee05fsm478290405e9.4.2026.12.27.20.28.43
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 20:28:43 -0800 (PST)
Message-ID: <6b31e57b.3c99f020.2283d0.2f5f@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Mon, 28 Dec 2026 04:28:43 -0000
X-Mailman-Approved-At: Mon, 28 Dec 2026 09:01:49 +0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-27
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

Hello,

Autobuild statistics for 2026-12-27
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  8  | 14  |  0  | 22  |
  2026.08.x  |  0  |  5  |  0  |  5  |
  2026.11.x  |  4  |  7  |  0  | 11  |
    master   | 83  | 204 |  3  | 290 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 22
                 libmad-0.16.5 | 11
                host-odb-2.4.0 | 9 
        python-automat-25.4.16 | 6 
        python-executing-2.3.0 | 6 
am33x-cm3-fb484c5e54f2e31cf... | 4 
    host-mender-artifact-4.4.2 | 4 
            host-mfgtools-0.02 | 4 
                     linux-7.4 | 4 
                    lua-ev-1.5 | 4 
             parsec-tool-0.7.0 | 4 
 qcom-db410c-firmware-1034.2.1 | 4 
cpuinfo-8a1772a0c5c447df2d1... | 3 
                    ffmpeg-9.1 | 3 
             fswebcam-20200725 | 3 
host-google-breakpad-f49c2f... | 3 
               libnpupnp-6.3.0 | 3 
                   perl-5.44.0 | 3 
           virglrenderer-1.3.0 | 3 
                bpftool-v7.5.0 | 2 
                        chawan | 2 
             dahdi-linux-3.4.0 | 2 
                drogon-v1.9.14 | 2 
            dt-utils-2023.11.0 | 2 
              fastfetch-2.73.1 | 2 
gcnano-binaries-7c181cacf89... | 2 
                      gdb-16.3 | 2 
             host-libbpf-1.6.2 | 2 
             host-rust-1.100.1 | 2 
         host-ti-cgt-pru-2.3.3 | 2 
libesmtp-v1.1.0-14-g335ee8d... | 2 
                libmbim-1.34.0 | 2 
               linux-pam-1.7.4 | 2 
          modem-manager-1.24.2 | 2 
               pulseaudio-17.0 | 2 
          python-grpclib-0.4.9 | 2 
                 rtptools-1.22 | 2 
              skalibs-2.14.3.0 | 2 
                  xxhash-0.8.4 | 2 
               aircrack-ng-1.7 | 1 
             batman-adv-2025.4 | 1 
                  boinc-8.2.11 | 1 
                  chawan-0.5.4 | 1 
              containerd-2.3.7 | 1 
               domoticz-2026.4 | 1 
dtv-scan-tables-15661aabc34... | 1 
falcosecurity-libs-e5c53d64... | 1 
              fftw-quad-3.3.10 | 1 
firmware-utils-c42a3bc53da8... | 1 
                 host-gdb-15.2 | 1 
host-mxsldr-2793a657ab7a224... | 1 
       host-nodejs-src-22.23.5 | 1 
   host-python-patch-ng-1.19.1 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
              imx-vpu-5.4.39.3 | 1 
      ipmitool-IPMITOOL_1_8_19 | 1 
               libglib2-2.90.2 | 1 
               libinput-1.31.3 | 1 
            libnetconf2-3.7.10 | 1 
            libqrtr-glib-1.4.0 | 1 
                libressl-4.4.1 | 1 
           libwebsockets-5.1.0 | 1 
             libxmlsec1-1.3.13 | 1 
                   libzlib-1.4 | 1 
                linux-5.15.227 | 1 
            linux-zigbee-0.3.1 | 1 
                   llvm-23.1.8 | 1 
                   lmdb-0.9.35 | 1 
                    lpty-1.2.2 | 1 
           lttng-libust-2.16.0 | 1 
       matchbox-keyboard-0.1.1 | 1 
                      mksh-59c | 1 
               mosquitto-2.1.4 | 1 
         multipath-tools-0.9.8 | 1 
                    musl-1.2.6 | 1 
          ncurses-6.6-20251231 | 1 
                    nodejs-src | 1 
           oath-toolkit-2.6.14 | 1 
                 octave-11.1.0 | 1 
                 openmpi-4.1.8 | 1 
      passt-2026_07_28.f8df3f1 | 1 
                         pcre2 | 1 
                prosody-13.0.8 | 1 
python-farama-notifications... | 1 
        python-mimeparse-2.0.0 | 1 
        python-mwclient-0.11.0 | 1 
          python-pathpy-12.5.0 | 1 
        python-pure-eval-0.2.4 | 1 
          python-pycares-5.2.1 | 1 
           python-pynacl-1.6.2 | 1 
                   qemu-11.1.3 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
rtl8192eu-c9314e0d846d2823a... | 1 
rtl8723ds-83191afe47af29d62... | 1 
rtl8812au-8ca6981f430493e5e... | 1 
                 rtl_433-25.12 | 1 
              syslog-ng-4.13.1 | 1 
            tpm2-pkcs11-1.10.1 | 1 
                    util-linux | 1 
               valgrind-3.27.1 | 1 
vexpress-firmware-901f81977... | 1 
x264-0480cb05fa188d37ae87e8... | 1 
                 xenomai-3.2.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |        aircrack-ng-1.7         | NOK | https://autobuild.buildroot.org/results/b7843dad1f433afd37c501612b69f140b0513b19 |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/0f266235f195e604d493757cb0f78004211d4522 | ORPH
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/a071ee84858769a61151cd80fea632fe1d0b0c75 | ORPH
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/b5ff8f07be38a3f7d1d3fae9fb4b34e4e4c993fd | ORPH
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/2c88679bf766938369787594a4470b88b1a2c294 | ORPH
powerpc64le  |       batman-adv-2025.4        | NOK | https://autobuild.buildroot.org/results/73d20d98f7194ec4959fffa0a020e48d04220b70 |     
  mips64el   |          boinc-8.2.11          | NOK | https://autobuild.buildroot.org/results/1532f494178c41a777f43c2818f2163891564a54 |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/118583cfe9501bc50bb7cf576a19bff093c58c3c |     
  aarch64    |         bpftool-v7.5.0         | NOK | https://autobuild.buildroot.org/results/01a4118c98af104e6022d7a2f82d7f872a7e1949 |     
  mips64el   |             chawan             | NOK | https://autobuild.buildroot.org/results/da41825a50b91f232838ee60601ba388c11b8b63 |     
   mips64    |             chawan             | NOK | https://autobuild.buildroot.org/results/31aed62ee5287c11459b7da4f7223c6e3cacb9e8 |     
  mips64el   |          chawan-0.5.4          | NOK | https://autobuild.buildroot.org/results/164974b11477d6afe987175f8edd790894ec4ad9 |     
   x86_64    |        containerd-2.3.7        | NOK | https://autobuild.buildroot.org/results/3cd1f0b5f05d7eab01257e51c70c0333cee1480f |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/fcd10b5968c461d41c2257488ad49cfb6d42b4b1 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/7a418f0bf04074e9de1289f0202e736ddaee01a8 |     
    arm      | cpuinfo-8a1772a0c5c447df2d1... | NOK | https://autobuild.buildroot.org/results/004e114c0d8ead021abba28b486042cd1025c1bf |     
    arm      |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/56cdbf0386b6489d7b71fc17f401adf4e1ced65c | ORPH
  mips64el   |       dahdi-linux-3.4.0        | NOK | https://autobuild.buildroot.org/results/bd3f53362ac446935ecea6afb21ac3e8fa9b7014 | ORPH
    i686     |        domoticz-2026.4         | NOK | https://autobuild.buildroot.org/results/b07b037c40f9db4db7735edb8f4930697955b170 |     
    arm      |         drogon-v1.9.14         | NOK | https://autobuild.buildroot.org/results/5571401ca76e76b7c5d59ab68e5f3903a0fececf |     
  mips64el   |         drogon-v1.9.14         | NOK | https://autobuild.buildroot.org/results/171479bac9e9c1cbea9c1a0bcbbe85680a3635b6 |     
    arm      |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/2a42c51c7956a04a036bf588e9470180623cc902 |     
powerpc64le  |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/c3795dcac2a5752a75d958372e3aa3a6296e882e |     
    arm      | dtv-scan-tables-15661aabc34... | NOK | https://autobuild.buildroot.org/results/c6ed8536ecf84edee1dc9bc22319960ef16e8c6e |     
  aarch64    | falcosecurity-libs-e5c53d64... | NOK | https://autobuild.buildroot.org/results/8b76066d49f980d32218d807759aec4a2a4511e7 |     
    i686     |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/90cc8c3939e5bd3b1af5f831b49a4bdfb1f9bc29 |     
  aarch64    |        fastfetch-2.73.1        | NOK | https://autobuild.buildroot.org/results/e4cc7ae23c3a8739a919cd92f81ceb39e743745d |     
    arm      |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/3a168b805307720157c75239d4ee017c800a2584 |     
    arm      |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/9857d146d4d5084e10d07309dd7355b4b3ce2a8b |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/1b869eaf251453244e1c811415d53164b694768e |     
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/f60b9d7c70e353f2b92c5689c6cb9aed139d253b | ORPH
  aarch64    | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/627ab4f2dd2adb88e43df2ab057b7f82704edfed |     
  riscv64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/a5369ebc4f74d07b682ee603ca6639fafcd6456f |     
   x86_64    |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/a5c7c3824b3c72dde2a6e2445695d415d8aae9bc |     
    i686     |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/a1c231f91d9fef243874514e1ae172c46dca0435 |     
  aarch64    | gcnano-binaries-7c181cacf89... | NOK | https://autobuild.buildroot.org/results/c86699558462428c62796af42d2996c191f7fb25 |     
  aarch64    | gcnano-binaries-7c181cacf89... | NOK | https://autobuild.buildroot.org/results/e7da5e638b592133e4a35fa7dc0fc987511cccf0 |     
powerpc64le  |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/cc68b0580a69c8def12a840e65d0c040f8d1ea15 | ORPH
powerpc64le  |            gdb-16.3            | NOK | https://autobuild.buildroot.org/results/2867ac2677f88a35be34b3a0b00aca0b803645f4 | ORPH
    arm      |         host-gdb-15.2          | NOK | https://autobuild.buildroot.org/results/967a2e9a7fd171665eac3aaafd73aab93f367cd5 | ORPH
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/ba2d94e4ff1c7bf4b5e68c133f99f60b0fe5e019 |     
    arm      | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/418a2c729b4004b925f1df218143c3922ce1148e |     
   x86_64    | host-google-breakpad-f49c2f... | NOK | https://autobuild.buildroot.org/results/ab5a3e0b2ca765b2e2327fdfb394fd76e04aa0cc |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/88dbc07f60c5f567c9fb147a28cbd63e85caab3b |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/308e91b8e2fe728d29d05f0be9230b1ebd6ced73 |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/509ace2a2b8570b00e20bddbea121bce7cfdfd8b |     
    arm      |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/863a094a2e85ea1f42c3fbaf7f1ead251613ef92 |     
  aarch64    |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/3667448028377568fb2ba1701cd156c87bc179eb |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/2ad651beb5d8dd054a9f24455dd595ac638bcdd3 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/d8a232141ad7ec2cb15b942a4a987906329606a0 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/73f22cdd95765bd26ce03f263f1ca3710beb7126 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/8ff41441a076a77fafc325d4dd02d4a7a71ef5ee |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/4e6748dc192ce690fb3c3df5f1444a0659a2f2b9 |     
    arm      | host-mxsldr-2793a657ab7a224... | NOK | https://autobuild.buildroot.org/results/26fbc906649f0097a691544100dafa86b619537e |     
  aarch64    |    host-nodejs-src-22.23.5     | NOK | https://autobuild.buildroot.org/results/36ffda8f9f4c2fd49f566e2dc91b557ddd749985 |     
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/48603deb9d97a89e01745345f452a508ad56a900 | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/7b58d289d530094f1f31e52b7fff12affb7e33df | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/b50d49931a4dba08be9257a5a335b16f7430b3dc | ORPH
  aarch64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/c3c22199ecfd082b10608c8c1f033d4b3ace5d08 | ORPH
    arm      |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/b2d98f5433a72d31f69542016e68725cf9a0390b | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/25c7d7069cd8eff102c704663a08f84a77d9a9b5 | ORPH
   x86_64    |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/98a35c9a13217b6bc4952d6fb5b5b089ea6f3000 | ORPH
powerpc64le  |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/71adb889fd922d6154569bbcf835f04f3a57f357 | ORPH
  mips64el   |         host-odb-2.4.0         | NOK | https://autobuild.buildroot.org/results/44b8c4e16b7ac06de3d11f7e3d034da6e8ff2b7a | ORPH
   x86_64    |  host-python-patch-ng-1.19.1   | NOK | https://autobuild.buildroot.org/results/4ae8e6dfd0ccbe43dc476a3e1076a4ba00e3c27a |     
  riscv64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/829b7335caf929599f8ff1aca62f1722eac630e4 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/fc9b6b65140068513ee970f6c85c748e23b8ed27 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/dcbece18ff4636fea14603572f30f02f01b4d5c8 |     
    arm      |     host-ti-cgt-pru-2.3.3      | NOK | https://autobuild.buildroot.org/results/8cdd4e5d1cde49f6080c1531937831cd22c8e30f |     
powerpc64le  | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/a1f345f0ba004ada9f1c68de46611ff4a939c6b5 |     
    arm      |        imx-vpu-5.4.39.3        | NOK | https://autobuild.buildroot.org/results/4cc7a2cea156d7e9f09a658c95a4c9094d24cf9c |     
    i686     |    ipmitool-IPMITOOL_1_8_19    | NOK | https://autobuild.buildroot.org/results/82f587bd9a024bf77e9f0dbc8dfc6a6d006b5dbb |     
  aarch64    | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/0804e73da3d27b492faeef04935f1b66e5bd04fb | ORPH
    i686     | libesmtp-v1.1.0-14-g335ee8d... | NOK | https://autobuild.buildroot.org/results/426d455a29f6800269700cc8678121709f2b6729 | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/b505af52cea14eb97bfe0f2b9960857f6a52407f |     
    i686     |        libinput-1.31.3         | NOK | https://autobuild.buildroot.org/results/18b1d99afa924868681e50f7c93056a556887b7c | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/d7276d987b90a1dd07e5e989c139d61f4ce64d82 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/22777c042e5d7f505712fc59490fda45eb61bf31 | ORPH
  aarch64    |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/db0683871232e03f1d2ec7ed775a1ad6d0612ce7 | ORPH
loongarch64  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/6ac6c63ea6cb27242ea6c0dbd340a557769068a2 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/c5aebffae251f1f31b39dc867dab8f34ef3cfc65 | ORPH
    arm      |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/337b568565c53b3196147e648b13559901e9b517 | ORPH
    hppa     |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/7b0176ba0321e479a53ef087a669a7256237ed99 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/f61107d18ecba43e0a33c90d0bbe5116ee471d04 | ORPH
powerpc64le  |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/3cac3b7a637fc7d03691e0fef6cd79cd23dfb2aa | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/83340c4d2a66cf54679cb762c632e881d99f4436 | ORPH
  mips64el   |         libmad-0.16.5          | NOK | https://autobuild.buildroot.org/results/b77bf44c11b5eed95681cb9c20f883f93a1d90f0 | ORPH
    arm      |         libmbim-1.34.0         | NOK | https://autobuild.buildroot.org/results/a08bfd83af525abb8c441a3717ce38680870c72c |     
    arm      |         libmbim-1.34.0         | NOK | https://autobuild.buildroot.org/results/6d4d92c35a589a44dc343dd8381510e19180ccb5 |     
   x86_64    |       libnetconf2-3.7.10       | NOK | https://autobuild.buildroot.org/results/11f4782f2c53c1fd3296398cbeec5fa31b6e426f |     
  mips64el   |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/360b3ae5762c4461e9761133dad3ef38986e01b2 |     
   x86_64    |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/29f5e799e606998c40ecb7b0fda01e6a502ceadd |     
    arm      |        libnpupnp-6.3.0         | NOK | https://autobuild.buildroot.org/results/deeebca532f006a8ae3bd976ad25ec4505601d3b |     
    arm      |       libqrtr-glib-1.4.0       | NOK | https://autobuild.buildroot.org/results/e29d2bf25d0db9260a1f3eae647d6075d2a2b37d |     
    arm      |         libressl-4.4.1         | NOK | https://autobuild.buildroot.org/results/a8310262e5feaf13d526c5bd900d3169a00baba2 | ORPH
  mips64el   |      libwebsockets-5.1.0       | NOK | https://autobuild.buildroot.org/results/eed7f231551ca89688dfde64635eb53b604016bb |     
powerpc64le  |       libxmlsec1-1.3.13        | NOK | https://autobuild.buildroot.org/results/789237d5fd79c57305cebfc31104c1704c9899c1 |     
   s390x     |          libzlib-1.4           | NOK | https://autobuild.buildroot.org/results/14720f9a46b73efa080063185ba48b66bf30b8f0 | ORPH
powerpc64le  |         linux-5.15.227         | NOK | https://autobuild.buildroot.org/results/63ba0ce39e3a70f645f11b82071c0929a016bae5 | ORPH
   x86_64    |           linux-7.4            | NOK | https://autobuild.buildroot.org/results/8639b21df4c177f86897537e05cd36baa3a18b45 | ORPH
    arm      |           linux-7.4            | NOK | https://autobuild.buildroot.org/results/93b31a31fbf66b95303e8d1c8e030af6ff0e6049 | ORPH
powerpc64le  |           linux-7.4            | NOK | https://autobuild.buildroot.org/results/66e050eb215c1ec06f30046e87935dff6cdde643 | ORPH
   x86_64    |           linux-7.4            | NOK | https://autobuild.buildroot.org/results/7519f859b9ed6788e2f1924c7632d43c08ee2d6e | ORPH
  mips64el   |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/41ab49637ae79ccccfa6ff1f313a71902bb48e5f | ORPH
   s390x     |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/041c4d7e2ff1c1c0c674c1d8540adf75a3118fa4 | ORPH
   x86_64    |       linux-zigbee-0.3.1       | NOK | https://autobuild.buildroot.org/results/bfc409c5b175c2f750bc56ded4de2ce99f691786 | ORPH
    arm      |          llvm-23.1.8           | NOK | https://autobuild.buildroot.org/results/c9c9b55808aba3a1b0e88a15745ae812102f1682 |     
  mips64el   |          lmdb-0.9.35           | NOK | https://autobuild.buildroot.org/results/c5a02fb0d55d7c75982b86255b8009886a5abb3d | ORPH
  mips64el   |           lpty-1.2.2           | NOK | https://autobuild.buildroot.org/results/99225f3db3508cefb14c8b3fcac5e102f5981855 |     
powerpc64le  |      lttng-libust-2.16.0       | NOK | https://autobuild.buildroot.org/results/ac04ddd0553296564fb1971ddda33121c1eb6c7a |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/460532e29715d1ca42d97fffab29557eed40a127 |     
   x86_64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/050177611e00a548c589001d6b088dddb2d11023 |     
    i686     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/2f7660068b32a3129de4b2257a6a94b0ccf47439 |     
  sparc64    |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/b9df6c430e71d980ba45dc4f4d3b568242b67550 |     
  sparc64    |    matchbox-keyboard-0.1.1     | NOK | https://autobuild.buildroot.org/results/902203d12fcd0b26b9ed5171eb51ea29190d5756 | ORPH
powerpc64le  |            mksh-59c            | NOK | https://autobuild.buildroot.org/results/f1673f195b1e4bd4dd94ce8aa51304c5b37a1c19 |     
    arm      |      modem-manager-1.24.2      | NOK | https://autobuild.buildroot.org/results/4458476dfcd4e9a715f0323082ab725416a2cc52 |     
    i686     |      modem-manager-1.24.2      | NOK | https://autobuild.buildroot.org/results/ac03065f4b0c30adb4dde59f4e89446858c595c9 |     
powerpc64le  |        mosquitto-2.1.4         | NOK | https://autobuild.buildroot.org/results/e92c666fe0519122a664108c7835025238b0e655 |     
  aarch64    |     multipath-tools-0.9.8      | NOK | https://autobuild.buildroot.org/results/e457fdbdac1f54da69d0d4b6f24a26c25f2b4a86 |     
    i686     |           musl-1.2.6           | NOK | https://autobuild.buildroot.org/results/496810b2a0bd191372457265619509e1c45565f4 |     
    arm      |      ncurses-6.6-20251231      | NOK | https://autobuild.buildroot.org/results/dca008a8748fd84e98861387e83bd07acc5a3f73 | ORPH
   x86_64    |           nodejs-src           | TIM | https://autobuild.buildroot.org/results/9e56dbbb62911650f2044b2a75b9fec986a05341 |     
powerpc64le  |      oath-toolkit-2.6.14       | NOK | https://autobuild.buildroot.org/results/63bb12cd621f103ad91bf86d5effbbed34fff1c9 |     
powerpc64le  |         octave-11.1.0          | NOK | https://autobuild.buildroot.org/results/4730ea3abd029c4a3cd9b720675ced3844ed0386 |     
  mips64el   |         openmpi-4.1.8          | NOK | https://autobuild.buildroot.org/results/72e130beef78cf3a0163767ccca7464d5095f5db |     
  aarch64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/ca230991be67e30c9e381dd3cc603a4aa5c24c6c |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/3fc863019f7606db6becfa64454ed166e181b136 |     
   x86_64    |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/7b1a5e797005c8105cec807176fd0385a7b49ae0 |     
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/097e12e2f6e2fe537de3353cae8f5ed4e08b4203 |     
microblazeel |    passt-2026_07_28.f8df3f1    | NOK | https://autobuild.buildroot.org/results/b6b2e044bd9b5731cc0009d2c50902b8d933f3e3 | ORPH
  mips64el   |             pcre2              | TIM | https://autobuild.buildroot.org/results/8ae9ee9e43bccc1ee2a8dfa34e8ce22913660a3f |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/f9a0900e1fe2058a5ad3248cf1f6ee060d33a071 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/b52d4c6375d3bfe52044bed1bc88f8b1d8917868 |     
  mips64el   |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/82301639c407c3c82ea7d325ffb17b61d3da0584 |     
    i686     |         prosody-13.0.8         | NOK | https://autobuild.buildroot.org/results/534271f3fbbebb08a04c9f247c9cf2343f5c99a1 |     
    arm      |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/26166259447f1c924e7158ef3093eba2d4b96482 | ORPH
    arm      |        pulseaudio-17.0         | NOK | https://autobuild.buildroot.org/results/c73828dc89f90e1903c6a388df9e19c3ef28476d | ORPH
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/15ab1f10b4e3f8ca84eeeb3630d34313b13bc32a |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/e75e5dc005765fedd0afb063d4d103d0eb71c347 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/fa1b5b0484df490b7318c14baee86ab91c0e59f0 |     
    arm      |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/f1cf3cc97db043c44c234e3a1612bda5729e66b0 |     
powerpc64le  |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/fd3fca8c2013d84d2f7f36bae057ccc32da170b8 |     
    i686     |     python-automat-25.4.16     | NOK | https://autobuild.buildroot.org/results/280d7ea5893893ecd51e5cc1fe6e363d6b9cb4cd |     
   x86_64    |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/3a20cd471737fb51342da690470518e6b46e701e |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/7aa7831ba542081c5009e120835e147b34694ecf |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/932da71e7cb1c8e25b27c1d68c35e9b97c5a87ef |     
    i686     |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/dae8b0efeae4354958c3d35102e666c13982f2c4 |     
  mips64el   |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/6da6d7c5d8899c5c512e51c3fd5aafc5cac9a130 |     
    i686     |     python-executing-2.3.0     | NOK | https://autobuild.buildroot.org/results/9194b45af571658de8ebdd882fec98c121aac53b |     
powerpc64le  | python-farama-notifications... | NOK | https://autobuild.buildroot.org/results/6cef7c994b369c19b87e09c3e5c21ec211e66761 |     
  mips64el   |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/bebfb2d40934cb2ce6e840462e50b172e4a998b0 |     
loongarch64  |      python-grpclib-0.4.9      | NOK | https://autobuild.buildroot.org/results/8414fe661a7663913c9a105176c118d002672e5f |     
  mips64el   |     python-mimeparse-2.0.0     | NOK | https://autobuild.buildroot.org/results/e1e8c1f03b0039066554dd77a680107b18ae7392 |     
   x86_64    |     python-mwclient-0.11.0     | NOK | https://autobuild.buildroot.org/results/d39513256c2bf71d2c3be9bec3b0b079a3e0d828 |     
  mips64el   |      python-pathpy-12.5.0      | NOK | https://autobuild.buildroot.org/results/25f04e7bf27fdaa9d5fb07d874fe00e5788b2aa1 |     
    arm      |     python-pure-eval-0.2.4     | NOK | https://autobuild.buildroot.org/results/076a3251022826cad791270584019d30dc386213 |     
powerpc64le  |      python-pycares-5.2.1      | NOK | https://autobuild.buildroot.org/results/70b1a6f0586f3f373ec6b2cb0da265a6eefd79a4 |     
   x86_64    |      python-pynacl-1.6.2       | NOK | https://autobuild.buildroot.org/results/ad1ce6e8b0cf0ecf7e26365d1ceedcfd0d89ec1e |     
  mips64el   | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/8da112a9d0ace4b0a9f5f0a4a18b8ed21295c70a |     
powerpc64le  | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/969c1bdfb868a6e9dcb0397a5c58a592f2c42a09 |     
    arm      | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/17a04b1c06c39bfe6e4fa2518446996830f3c719 |     
powerpc64le  | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/cb200bf799dd3cf659feebf9013dd04ea4f1b255 |     
powerpc64le  |          qemu-11.1.3           | NOK | https://autobuild.buildroot.org/results/b806c3677a3da17e948c56e2c37b520dd590a507 |     
   mips64    | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/edeadd23d1388ded93a06ad91f6f8fca85d49519 |     
    i686     | rtl8192eu-c9314e0d846d2823a... | NOK | https://autobuild.buildroot.org/results/d0596989a9025b58da4bef7bc26ff95e552c49d0 |     
    i686     | rtl8723ds-83191afe47af29d62... | NOK | https://autobuild.buildroot.org/results/d3bb34345a0f20df199a170dc5c4eacdf88d3627 |     
powerpc64le  | rtl8812au-8ca6981f430493e5e... | NOK | https://autobuild.buildroot.org/results/20d3c03d865e8a828225c64615153d7b00be08de |     
  mips64el   |         rtl_433-25.12          | NOK | https://autobuild.buildroot.org/results/e2b831576d4afbca3ee77d6fc9a028b5032a3585 |     
   mipsel    |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/dfe47ff824503850c74229f9a39530afae597834 | ORPH
  aarch64    |         rtptools-1.22          | NOK | https://autobuild.buildroot.org/results/408b325e7c711555491c61dd6dd060fb3177ada0 | ORPH
  aarch64    |        skalibs-2.14.3.0        | NOK | https://autobuild.buildroot.org/results/21a2ab99c3492d70926713861a235fea16a60cc2 |     
   x86_64    |        skalibs-2.14.3.0        | NOK | https://autobuild.buildroot.org/results/9532f30a7d3a229334be2e9b31c24d0f20852b70 |     
    arm      |        syslog-ng-4.13.1        | NOK | https://autobuild.buildroot.org/results/345141419e86a46606c2ad38533c5eceb14125c3 |     
    arm      |       tpm2-pkcs11-1.10.1       | NOK | https://autobuild.buildroot.org/results/00b1070781bdf473db69badd3514187fb86f0d94 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/1aec2586d99c6b6b0f14e6b076ce88d9429ccd7d |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/63310943545d566d5be8e67f87283ac5b3edb59e |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/801dc3255df7f17eac5a396b2fb39058329ca874 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/ed2f4a9ec301f49943cbd446fc8835a683fb9c77 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/204db130e76f90fcbb3f69e961993ee70bcbe9c4 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/f92c17f8149319406fd352e2c29934e69bf20b38 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/ae4b257ffbd81e280fedf6ee5059eb0afae19952 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/3c7a7ebf9208d779eda96e6d2b856017bf6f63a4 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/1320bfb4bfc0c62d842d2696a54c6e9de36629fa |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/d16e24c1be477ffbf300bb9f243a0ef5b08044b3 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c67070dc417354e2b0c113da738e845d1f73b612 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/1c9051eeba627419dc54be1d57b67d956f682e07 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/eb9e2461e230fd8b014690821d41f7c9df5e30e7 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/316d4701517d76f47a531c8ac1ead892b6d3408a |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/ff3d44b0e6b6673ca6a20ef831e29d0467fffdae |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/a1c0c66ce13bd7e75a5801f07bff7edc5350e12e |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/fb98174fd05b446da2bd3cf1aff7f1028b5da046 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/08735972f6c8bd55726bc1c49ad5326d1529c92b |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/74d3551808d7efbc42359d1aabe93403c0d61305 |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/e0a2232783e0d4679fe95b5c36895424f9d03e44 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/67117d71a29af56c6d8a45a5601a33a0d417d955 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/6f5bd4da5f9b05e9235a0b594fed35581b5a6a8f |     
   mips64    |           util-linux           | TIM | https://autobuild.buildroot.org/results/a49c8b7ce2faaf7fb8331c75e9021495757d81b2 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/53fa5e060f9e77e3c58973fdf1eda014ccf606ec | ORPH
  aarch64    | vexpress-firmware-901f81977... | NOK | https://autobuild.buildroot.org/results/c7d37390530d8f1d52fce183b44596142e7938d4 | ORPH
  mips64el   |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/a64a87ebc284b654ca517f0df0f89a93ee964b43 |     
   x86_64    |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/c6de19980fe0c2d2d3d0573ccecedc1f0330d314 |     
    mips     |      virglrenderer-1.3.0       | NOK | https://autobuild.buildroot.org/results/59f58a394426bad49614333b7f1d11860be43258 |     
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/6d8ac9a0d037d2f9f687097e5ab2015886aea62e |     
  mips64el   |         xenomai-3.2.5          | NOK | https://autobuild.buildroot.org/results/2bfe69defa72ac4be6b8cdd4a0d61d8539252740 |     
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/1b16a85e871eea11f47a5214ab57fc32e1999e82 | ORPH
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/a75fcb014d717126206d90b0fd9e8180fbc7ddb6 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

              fftw-quad-3.3.10 | 2 
                       unknown | 2 
             dahdi-linux-3.3.0 | 1 
                 glibmm-2.76.0 | 1 
ulog-0389d243352255f6182326... | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/d625b7cc9ffddb03a206cc8c9a9088fd6328a0be | ORPH
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/f8e784beb30acfdfc7319a6fc8df9ca607bee41a | ORPH
powerpc64le  |        fftw-quad-3.3.10        | NOK | https://autobuild.buildroot.org/results/f09a17e21d4987447e92a2ea5dce1057524a19c1 | ORPH
    i686     |         glibmm-2.76.0          | NOK | https://autobuild.buildroot.org/results/8b0f996eb5e3fcc2defc8eeb9779837ee0d2d991 |     
   x86_64    | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/107a8719aa18241c836c1c850366e717811860e0 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/4e2f9719d900377e692716fa3230755cb00ab544 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/3ad7a0c0b3f5d11198df36efde96a5cfff52c39d |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

                   dbus-1.16.2 | 1 
            gdk-pixbuf-2.42.12 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
rtl8189es-0a5d04114fac3c9f4... | 1 
                 uclibc-1.0.59 | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   sparc     |          dbus-1.16.2           | NOK | https://autobuild.buildroot.org/results/a594eef1e3bb89ebafcff7a4a8475621bc5e7a89 | ORPH
    i686     |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/62759acccb14bdef4e1782eb95f67448f27741f5 | ORPH
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/d1881db54f121a164b58ce5895da583881170ab0 |     
  mips64el   | rtl8189es-0a5d04114fac3c9f4... | NOK | https://autobuild.buildroot.org/results/bddd65577cadf245cc6f1ea35da082f728841441 |     
    arc      |         uclibc-1.0.59          | NOK | https://autobuild.buildroot.org/results/3b785ee6782e7edf3a1adf3a26ce78300c7c48a7 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 3 
                       unknown | 3 
              dropbear-2026.95 | 2 
              host-bison-3.8.2 | 1 
            host-go-src-1.27.5 | 1 
    host-mender-artifact-4.0.0 | 1 
                libdnet-1.18.0 | 1 
                libressl-4.3.2 | 1 
package/linux-headers/linux... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/3d0d2cacbc84fb81308e127c5c6498192671c0ba |     
   x86_64    |        dropbear-2026.95        | NOK | https://autobuild.buildroot.org/results/1aa1e0f4eaa7923bb286f4bd963c89e5ecf56fac |     
   x86_64    |        host-bison-3.8.2        | NOK | https://autobuild.buildroot.org/results/4c3ff0ca754a74a8fdeb83bca40d94d2e1aceee9 | ORPH
    i686     |       host-go-src-1.27.5       | NOK | https://autobuild.buildroot.org/results/99abb9193b723da8bfb3ca6b73d9b29b52ea1169 |     
  aarch64    |   host-mender-artifact-4.0.0   | NOK | https://autobuild.buildroot.org/results/f03a204aa9646a703e16d41a059f2f0dd7ea4105 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/4863c8324dfcc4222843e841a9eb6fd737036032 |     
powerpc64le  |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/e0852ee8682f5c92f10c456fdd817c539678c482 |     
  mips64el   |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/c9a76d85480d441a0e0a22d9b1031c4fb9b4e210 |     
  aarch64    |         libdnet-1.18.0         | NOK | https://autobuild.buildroot.org/results/7ebb6e1d56a6ee72ca8f9c21cc46e73b1d3ef882 | ORPH
    arm      |         libressl-4.3.2         | NOK | https://autobuild.buildroot.org/results/12d9fabd86bac93e6d16b6a8dbcb34bb5c025458 | ORPH
   x86_64    | package/linux-headers/linux... | NOK | https://autobuild.buildroot.org/results/4b3b50617db197935ccc2ce8a981c11394953421 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/941a531aaed18cc299bb5ffc20ecdf5c3bd84bec |     
   arceb     |            unknown             | NOK | https://autobuild.buildroot.org/results/c04417e987833e0f7496126ec664d43499e0fea6 |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/347c0d5593081873cfb06a525e17b5df909e6c0c |     


Packages having a newer version
===============================

             name              | found by |        link to release-monitoring.org         |   version    |   upstream   | orph?
-------------------------------+----------+-----------------------------------------------+--------------+--------------+-------
                  aardvark-dns |  DISTRO  | https://release-monitoring.org/project/242641 | v1.17.1      | 2.1.0        | ORPH
                           ace |  DISTRO  | https://release-monitoring.org/project/242395 | 8.0.5        | 8.0.7        | ORPH
                        acpica |  DISTRO  | https://release-monitoring.org/project/000018 | 20260930     | 20261217     | ORPH
                      adsp-ldr |  DISTRO  | https://release-monitoring.org/project/388235 | 1.0.1        | 1.0.3        |     
            adwaita-icon-theme |  DISTRO  | https://release-monitoring.org/project/013117 | 3.37.2       | 51.0         |     
                       agentpp |  DISTRO  | https://release-monitoring.org/project/021316 | 4.7.2        | 5.0.2        |     
                        alfred |  DISTRO  | https://release-monitoring.org/project/241870 | 2022.1       | 2026.4       | ORPH
                 android-tools |  GUESS   | https://release-monitoring.org/project/226905 | 4.2.2+git... | 37.0.1       |     
                      apitrace |  DISTRO  | https://release-monitoring.org/project/006170 | 13.0         | 15.0.1       |     
                      apparmor |  DISTRO  | https://release-monitoring.org/project/094819 | 4.1.8        | 5.0.2        |     
                         argus |  DISTRO  | https://release-monitoring.org/project/000107 | 3.0.8.2      | 5.0.4        | ORPH
                     armadillo |  DISTRO  | https://release-monitoring.org/project/007006 | 15.8.0       | 15.8.1       |     
                         asn1c |  DISTRO  | https://release-monitoring.org/project/016926 | 0.9.28       | 0.9.29       |     
                        assimp |  DISTRO  | https://release-monitoring.org/project/006988 | 6.0.5        | 6.0.6        | ORPH
                  at-spi2-core |  DISTRO  | https://release-monitoring.org/project/007841 | 2.58.2       | 2.62.2       |     
                         atftp |  DISTRO  | https://release-monitoring.org/project/015219 | 0.8.0        | 0.8.1        |     
                         atkmm |  DISTRO  | https://release-monitoring.org/project/007962 | 2.36.3       | 2.36.4       |     
                     atkmm2_28 |  DISTRO  | https://release-monitoring.org/project/373360 | 2.28.4       | 2.28.5       |     
                         audit |  DISTRO  | https://release-monitoring.org/project/015225 | 3.1.5        | 4.2.2        | ORPH
                        augeas |  DISTRO  | https://release-monitoring.org/project/007017 | 1.14.1       | 1.15.0       | ORPH
              autoconf-archive |  DISTRO  | https://release-monitoring.org/project/000142 | 2024.10.16   | 2026.12.26   | ORPH
                        autofs |  DISTRO  | https://release-monitoring.org/project/000140 | 5.1.9        | 5.2.1        |     
                      automake |  DISTRO  | https://release-monitoring.org/project/000144 | 1.16.5       | 1.20         | ORPH
                  b43-fwcutter |  DISTRO  | https://release-monitoring.org/project/000152 | 019          | 021          |     
                          bash |  DISTRO  | https://release-monitoring.org/project/000166 | 5.2.37       | 5.3          | ORPH
               bash-completion |  DISTRO  | https://release-monitoring.org/project/005667 | 2.18.0       | 2.19.0       |     
                           bat |  DISTRO  | https://release-monitoring.org/project/241901 | 0.26.1       | 0.27.0       |     
                        batctl |  DISTRO  | https://release-monitoring.org/project/014740 | 2024.2       | 2026.4       |     
                    batman-adv |  DISTRO  | https://release-monitoring.org/project/019529 | 2025.4       | 2026.4       |     
                   bats-assert |  DISTRO  | https://release-monitoring.org/project/372274 | 2.2.0        | 2.2.5-0      |     
                     bats-core |  DISTRO  | https://release-monitoring.org/project/010587 | 1.13.0       | 1.14.0       |     
                  bcache-tools |  DISTRO  | https://release-monitoring.org/project/021397 | 1.0.8        | 1.1          | ORPH
                    berkeleydb |  GUESS   | https://release-monitoring.org/project/138386 | 5.3.28       | 18.1.23      | ORPH
                      binutils |  DISTRO  | https://release-monitoring.org/project/007981 | 2.46.1       | 2.47         |     
                          bird |  DISTRO  | https://release-monitoring.org/project/000192 | 2.20.1       | 3.4.1        |     
                       bitcoin |  DISTRO  | https://release-monitoring.org/project/013618 | 32.1         | 32.2         |     
                       bitwise |  DISTRO  | https://release-monitoring.org/project/111150 | 0.50         | 0.70         |     
                        blake3 |  DISTRO  | https://release-monitoring.org/project/369414 | 1.8.3        | 1.8.9        |     
                    bluez-alsa |  DISTRO  | https://release-monitoring.org/project/021324 | 4.3.1        | 5.0.0        |     
                          bmon |  DISTRO  | https://release-monitoring.org/project/000209 | 4.0          | 5.0          | ORPH
                         boinc |  DISTRO  | https://release-monitoring.org/project/000211 | 8.2.11       | 8.2.15       |     
                         boost |  DISTRO  | https://release-monitoring.org/project/006845 | 1.83.0       | 1.93.0       |     
                         botan |  DISTRO  | https://release-monitoring.org/project/000214 | 3.11.1       | 3.14.1       | ORPH
                       bpftool |  DISTRO  | https://release-monitoring.org/project/328454 | v7.5.0       | 7.8.1        |     
                      bpftrace |  DISTRO  | https://release-monitoring.org/project/141354 | 0.27.0       | 0.27.1       |     
                        brltty |  DISTRO  | https://release-monitoring.org/project/000220 | 6.8          | 6.9.1        |     
                   btrfs-progs |  DISTRO  | https://release-monitoring.org/project/000227 | 6.10         | 7.3          | ORPH
                        bustle |  DISTRO  | https://release-monitoring.org/project/006428 | 0.8.0        | 0.14.0       | ORPH
                        bwm-ng |  DISTRO  | https://release-monitoring.org/project/009590 | 0.6.3        | 0.7.1        |     
                        c-icap |  DISTRO  | https://release-monitoring.org/project/021325 | 0.5.14       | 0.6.6        | ORPH
                   c-periphery |  DISTRO  | https://release-monitoring.org/project/021328 | 2.4.3        | 2.5.2        |     
                         cairo |  DISTRO  | https://release-monitoring.org/project/000247 | 1.18.4       | 1.18.6       |     
                       cairomm |  DISTRO  | https://release-monitoring.org/project/007959 | 1.16.2       | 1.18.1       |     
                   cairomm1_14 |  DISTRO  | https://release-monitoring.org/project/369459 | 1.14.5       | 1.14.6       |     
                     can-utils |  DISTRO  | https://release-monitoring.org/project/010554 | 2025.01      | 2026.12      |     
                     cantarell |  DISTRO  | https://release-monitoring.org/project/010888 | 0.0.25       | 0.311        | ORPH
                     capnproto |  DISTRO  | https://release-monitoring.org/project/011515 | 0.10.4       | 1.6.1        |     
                        ccache |  DISTRO  | https://release-monitoring.org/project/000257 | 4.14.3       | 4.14.4       |     
                        cdrkit |  DISTRO  | https://release-monitoring.org/project/010520 | 1.1.11       | 1.1.11-5     |     
                        chawan |  DISTRO  | https://release-monitoring.org/project/392954 | 0.5.4        | 0.5.5        |     
                   checkpolicy |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       | ORPH
                       chicken |  DISTRO  | https://release-monitoring.org/project/000280 | 5.4.0        | 6.1.0        |     
                    cifs-utils |  DISTRO  | https://release-monitoring.org/project/000287 | 7.8          | 7.9          |     
                         cli11 |  DISTRO  | https://release-monitoring.org/project/020578 | 2.6.1        | 2.7.2        |     
                        clinfo |  DISTRO  | https://release-monitoring.org/project/010503 | 3.0.25.02.14 | 3.1.26.09.26 |     
                   cloudflared |  DISTRO  | https://release-monitoring.org/project/186920 | 2026.10.4    | 2026.12.2    |     
                        clpeak |  DISTRO  | https://release-monitoring.org/project/015180 | 1.1.5        | 3.1.1        |     
                         cmake |  DISTRO  | https://release-monitoring.org/project/000306 | 4.4.4        | 4.5.2        |     
                   cni-plugins |  DISTRO  | https://release-monitoring.org/project/096794 | 1.7.1        | 1.10.0       |     
                      collectd |  DISTRO  | https://release-monitoring.org/project/017702 | 5.12.0       | 6.4.0        | ORPH
                      collectl |  DISTRO  | https://release-monitoring.org/project/000330 | 4.3.20.1     | 4.3.20.3     |     
                 comix-cursors |  DISTRO  | https://release-monitoring.org/project/021882 | 0.9.1        | 0.10.1       | ORPH
                      composer |  DISTRO  | https://release-monitoring.org/project/009710 | 2.11.1       | 2.11.4       |     
                        conmon |  DISTRO  | https://release-monitoring.org/project/096793 | 2.1.8        | 2.2.1        |     
               conntrack-tools |  DISTRO  | https://release-monitoring.org/project/000338 | 1.4.8        | 1.4.9        | ORPH
                    containerd |  DISTRO  | https://release-monitoring.org/project/016460 | 2.3.7        | 2.4.4        |     
       containers-image-config |  DISTRO  | https://release-monitoring.org/project/378977 | v5.35.0      | 5.36.2       | ORPH
                      coremark |  DISTRO  | https://release-monitoring.org/project/141619 | 1.01         | 1.02         |     
                     coreutils |  DISTRO  | https://release-monitoring.org/project/000343 | 9.12         | 9.13         | ORPH
                   cpp-httplib |  DISTRO  | https://release-monitoring.org/project/274636 | 0.48.0       | 0.73.0       |     
                          crun |  DISTRO  | https://release-monitoring.org/project/096792 | 1.24         | 1.32         |     
                          cups |  DISTRO  | https://release-monitoring.org/project/000380 | 2.4.20       | 2.4.21       |     
                      cutelyst |  DISTRO  | https://release-monitoring.org/project/021335 | 3.5.0        | 5.2.0        |     
                          dado |  DISTRO  | https://release-monitoring.org/project/058442 | 1.8.3-1      | 2.2.0-1      |     
                   dahdi-tools |  DISTRO  | https://release-monitoring.org/project/010252 | 3.3.0        | 3.4.0        | ORPH
                          daq3 |  DISTRO  | https://release-monitoring.org/project/212345 | 3.0.27       | 3.0.29       |     
                         dav1d |  DISTRO  | https://release-monitoring.org/project/018920 | 1.5.5        | 1.6.0        |     
                        davici |  DISTRO  | https://release-monitoring.org/project/021340 | 1.4          | 1.7          | ORPH
                      dbus-cxx |  DISTRO  | https://release-monitoring.org/project/242464 | 2.5.2        | 2.6.2        |     
                   dbus-python |  DISTRO  | https://release-monitoring.org/project/000402 | 1.5.0        | 1.5.1        | ORPH
                         dc3dd |  DISTRO  | https://release-monitoring.org/project/015086 | 7.2.641      | 7.3.1        | ORPH
                   debianutils |  DISTRO  | https://release-monitoring.org/project/021341 | 4.11         | 5.25         | ORPH
                    dehydrated |  DISTRO  | https://release-monitoring.org/project/011312 | 0.7.1        | 0.7.2        |     
                         delve |  DISTRO  | https://release-monitoring.org/project/040149 | 1.22.1       | 1.28.0       |     
            desktop-file-utils |  DISTRO  | https://release-monitoring.org/project/000421 | 0.26         | 0.29         | ORPH
                      dhcpdump |  DISTRO  | https://release-monitoring.org/project/021415 | 1.9          | 2.02         | ORPH
                        dialog |  DISTRO  | https://release-monitoring.org/project/000431 | 1.3-20251001 | 1.3-20260721 | ORPH
                     ding-libs |  DISTRO  | https://release-monitoring.org/project/013710 | 0.6.2        | 0.7.0        |     
         distribution-registry |  DISTRO  | https://release-monitoring.org/project/378976 | v3.1.2       | 3.1.5        |     
                          dlib |  DISTRO  | https://release-monitoring.org/project/018600 | 19.24.9      | 20.1         |     
                    docker-cli |  DISTRO  | https://release-monitoring.org/project/021076 | 29.10.1      | 29.10.2      |     
             docker-cli-buildx |  DISTRO  | https://release-monitoring.org/project/325723 | 0.25.0       | 0.39.1       | ORPH
                docker-compose |  DISTRO  | https://release-monitoring.org/project/006185 | 5.8.0        | 5.8.1        |     
         docker-credential-gcr |  DISTRO  | https://release-monitoring.org/project/377457 | v2.2.2       | 2.2.4        |     
                 docker-engine |  DISTRO  | https://release-monitoring.org/project/000447 | 29.10.1      | 29.10.2      |     
                      dos2unix |  DISTRO  | https://release-monitoring.org/project/000453 | 7.5.7        | 7.5.8        |     
                       doxygen |  DISTRO  | https://release-monitoring.org/project/000457 | 1.16.1       | 1.18.0       | ORPH
                    drbd-utils |  DISTRO  | https://release-monitoring.org/project/389396 | 9.34.0       | 9.36.2       |     
                      drm-info |  DISTRO  | https://release-monitoring.org/project/299264 | 2.10.0       | 2.11.0       |     
                            dt |  DISTRO  | https://release-monitoring.org/project/021844 | 18.32        | 21.27        | ORPH
                           dtc |  DISTRO  | https://release-monitoring.org/project/016911 | 1.7.2        | 1.8.1        |     
                      dump1090 |  DISTRO  | https://release-monitoring.org/project/231403 | 10.2         | 11.1         |     
                          dust |  DISTRO  | https://release-monitoring.org/project/141344 | 1.2.3        | 1.2.8        | ORPH
                      earlyoom |  DISTRO  | https://release-monitoring.org/project/017392 | 1.7          | 1.9.0        |     
                      easy-rsa |  DISTRO  | https://release-monitoring.org/project/017770 | 3.1.7        | 3.2.7        |     
                        efivar |  DISTRO  | https://release-monitoring.org/project/000664 | 39           | 40           | ORPH
                      ejabberd |  DISTRO  | https://release-monitoring.org/project/000667 | 24.07        | 26.12        |     
                       elf2flt |  DISTRO  | https://release-monitoring.org/project/115314 | 2024.05      | 2026.11      | ORPH
                      elfutils |  DISTRO  | https://release-monitoring.org/project/005679 | 0.195        | 0.197        | ORPH
                       enchant |  DISTRO  | https://release-monitoring.org/project/006601 | 2.3.3        | 2.8.22       |     
                 enlightenment |  DISTRO  | https://release-monitoring.org/project/000698 | 0.25.4       | 0.28.0       |     
                        erlang |  DISTRO  | https://release-monitoring.org/project/000707 | 26.2.5.21    | 29.2.1       |     
                   erlang-eimp |  DISTRO  | https://release-monitoring.org/project/017060 | 1.0.23       | 1.0.27       |     
                  erlang-jiffy |  DISTRO  | https://release-monitoring.org/project/009323 | 2.0.2        | 2.1.0        |     
                   erlang-jose |  DISTRO  | https://release-monitoring.org/project/016913 | 1.11.10      | 1.11.13      |     
                erlang-p1-acme |  DISTRO  | https://release-monitoring.org/project/045375 | 1.0.23       | 1.0.32       |     
           erlang-p1-cache-tab |  DISTRO  | https://release-monitoring.org/project/008757 | 1.0.31       | 1.0.34       |     
              erlang-p1-mqtree |  DISTRO  | https://release-monitoring.org/project/020220 | 1.0.17       | 1.0.20       |     
              erlang-p1-oauth2 |  DISTRO  | https://release-monitoring.org/project/009302 | 0.6.14       | 1.0.18       |     
                 erlang-p1-sip |  DISTRO  | https://release-monitoring.org/project/010576 | 1.0.54       | 1.0.62       |     
          erlang-p1-stringprep |  DISTRO  | https://release-monitoring.org/project/009222 | 1.0.30       | 1.0.34       |     
                 erlang-p1-tls |  DISTRO  | https://release-monitoring.org/project/010455 | 1.1.21       | 1.1.27       |     
               erlang-p1-utils |  DISTRO  | https://release-monitoring.org/project/008643 | 1.0.26       | 1.0.29       |     
               erlang-p1-yconf |  DISTRO  | https://release-monitoring.org/project/045378 | 1.0.16       | 1.0.23       |     
                erlang-p1-zlib |  DISTRO  | https://release-monitoring.org/project/009283 | 1.0.13       | 1.0.16       |     
                   erofs-utils |  DISTRO  | https://release-monitoring.org/project/063188 | 1.8.10       | 1.9.4        |     
                      espflash |  DISTRO  | https://release-monitoring.org/project/373490 | 4.6.0        | 4.7.0        |     
                      execline |  DISTRO  | https://release-monitoring.org/project/005482 | 2.9.6.1      | 2.10.0.0     |     
                        exempi |  DISTRO  | https://release-monitoring.org/project/000767 | 2.6.3        | 2.6.6        |     
                    exfatprogs |  DISTRO  | https://release-monitoring.org/project/094441 | 1.2.9        | 1.4.5        |     
                           eza |  DISTRO  | https://release-monitoring.org/project/369474 | 0.23.3       | 0.23.5       |     
                    f2fs-tools |  DISTRO  | https://release-monitoring.org/project/014689 | 1.16.0       | 1.17.0       |     
                         faad2 |  DISTRO  | https://release-monitoring.org/project/013755 | 2.11.2       | 2.11.4       |     
                      fakeroot |  DISTRO  | https://release-monitoring.org/project/012048 | 1.37.2       | 2.1.4        | ORPH
                      faketime |  DISTRO  | https://release-monitoring.org/project/021348 | 0.9.12       | 0.9.14       | ORPH
                        fbterm |  DISTRO  | https://release-monitoring.org/project/008331 | 1.7.0        | 1.8          | ORPH
                          fcft |  DISTRO  | https://release-monitoring.org/project/143240 | 3.3.2        | 3.4.0        | ORPH
                            fd |  DISTRO  | https://release-monitoring.org/project/373722 | 10.3.0       | 10.5.2       |     
                       fdk-aac |  DISTRO  | https://release-monitoring.org/project/016208 | 2.0.3        | 3.0.0        |     
                           feh |  DISTRO  | https://release-monitoring.org/project/000790 | 3.13.1       | 3.14         |     
                   fftw-double |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
              fftw-long-double |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                     fftw-quad |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                   fftw-single |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                          ficl |  DISTRO  | https://release-monitoring.org/project/021430 | 3.071        | 3071         |     
                     findutils |  DISTRO  | https://release-monitoring.org/project/000812 | 4.10.0       | 4.11.0       | ORPH
                           fio |  DISTRO  | https://release-monitoring.org/project/000806 | 3.42         | 3.43         |     
                  firmware-imx |  GUESS   | https://release-monitoring.org/project/390526 | 8.30         | 8.31         |     
                       flannel |  DISTRO  | https://release-monitoring.org/project/007421 | 0.26.0       | 0.29.0       |     
                    flare-game |  DISTRO  | https://release-monitoring.org/project/021434 | 1.14         | 1.15         |     
                      flashrom |  DISTRO  | https://release-monitoring.org/project/010202 | 1.7.0        | 1.8.0        |     
                        flatcc |  DISTRO  | https://release-monitoring.org/project/021350 | 0.6.1        | 0.6.4        |     
                          flex |  DISTRO  | https://release-monitoring.org/project/000819 | 2.6.4        | 2.7.26       | ORPH
                          fltk |  DISTRO  | https://release-monitoring.org/project/000823 | 1.3.7        | 1.4.5        | ORPH
                    fluent-bit |  DISTRO  | https://release-monitoring.org/project/267335 | 5.1.2        | 5.2.2        |     
                    fluidsynth |  DISTRO  | https://release-monitoring.org/project/010437 | 2.5.7        | 2.6.4        |     
                       fmtools |  DISTRO  | https://release-monitoring.org/project/021435 | 2.0.7        | 2.0.8        | ORPH
                    fontconfig |  DISTRO  | https://release-monitoring.org/project/000827 | 2.17.1       | 2.19.0       | ORPH
                          foot |  DISTRO  | https://release-monitoring.org/project/141611 | 1.28.0       | 1.29.0       | ORPH
                         fping |  DISTRO  | https://release-monitoring.org/project/000834 | 5.4          | 5.6          |     
                      freeipmi |  DISTRO  | https://release-monitoring.org/project/000848 | 1.6.18       | 1.6.20       |     
             freeradius-server |  DISTRO  | https://release-monitoring.org/project/000853 | 3.2.10       | 3.2.11       |     
                       freerdp |  DISTRO  | https://release-monitoring.org/project/010442 | 2.11.8       | 3.35.0       | ORPH
                      freetype |  DISTRO  | https://release-monitoring.org/project/000854 | 2.14.3       | 2.15.0       |     
                         ftxui |  DISTRO  | https://release-monitoring.org/project/373193 | 6.1.9        | 7.0.3        |     
                fuse-overlayfs |  DISTRO  | https://release-monitoring.org/project/101220 | 1.13         | 1.18         |     
                          fwup |  DISTRO  | https://release-monitoring.org/project/021438 | 1.9.1        | 1.17.2       |     
                         fwupd |  DISTRO  | https://release-monitoring.org/project/005833 | 2.0.4        | 2.1.10       |     
                     fwupd-efi |  DISTRO  | https://release-monitoring.org/project/326081 | 1.8          | 1.9          |     
                          gawk |  DISTRO  | https://release-monitoring.org/project/000868 | 5.4.1        | 5.4.2        | ORPH
                           gcr |  DISTRO  | https://release-monitoring.org/project/011801 | 4.4.0.1      | 4.4.1        | ORPH
                          gdal |  DISTRO  | https://release-monitoring.org/project/000881 | 3.11.4       | 3.13.4       |     
                    gdk-pixbuf |  DISTRO  | https://release-monitoring.org/project/009533 | 2.42.12      | 2.44.8       | ORPH
                     genext2fs |  DISTRO  | https://release-monitoring.org/project/021440 | 1.6.2        | 1.7.6        |     
                     gengetopt |  DISTRO  | https://release-monitoring.org/project/000892 | 2.23         | 2.23.1       |     
                        gensio |  DISTRO  | https://release-monitoring.org/project/067634 | 3.0.4        | 3.0.5        |     
                   gettext-gnu |  DISTRO  | https://release-monitoring.org/project/000898 | 0.22.4       | 1.0          | ORPH
                        gflags |  DISTRO  | https://release-monitoring.org/project/008735 | 2.2.2        | 2.3.1        |     
                   ghostscript |  DISTRO  | https://release-monitoring.org/project/001157 | 10.08.0      | 10.08.1      |     
                           git |  DISTRO  | https://release-monitoring.org/project/005350 | 2.54.1       | 2.98.0       |     
                     git-crypt |  DISTRO  | https://release-monitoring.org/project/017093 | 0.7.0        | 0.8.0        | ORPH
                 gitlab-runner |  DISTRO  | https://release-monitoring.org/project/011337 | 15.5.0       | 19.7.0       |     
               glib-networking |  DISTRO  | https://release-monitoring.org/project/021353 | 2.76.0       | 2.90.1       | ORPH
                           glm |  DISTRO  | https://release-monitoring.org/project/001181 | 1.0.1        | 1.0.3        | ORPH
                          glog |  DISTRO  | https://release-monitoring.org/project/008732 | 0.7.0        | 0.7.1        |     
            gmrender-resurrect |  DISTRO  | https://release-monitoring.org/project/021445 | 0.3          | 0.3.1        |     
                        gnupg2 |  DISTRO  | https://release-monitoring.org/project/001215 | 2.5.24       | 2.5.25       |     
                       gnuplot |  DISTRO  | https://release-monitoring.org/project/001216 | 6.0.4        | 6.0.6        |     
                     gocryptfs |  DISTRO  | https://release-monitoring.org/project/021085 | 2.3.2        | 2.7.0        |     
                       granite |  DISTRO  | https://release-monitoring.org/project/005410 | 6.2.0        | 7.9.0        | ORPH
                graphicsmagick |  DISTRO  | https://release-monitoring.org/project/001248 | 1.3.46       | 1.3.50       |     
                          grpc |  DISTRO  | https://release-monitoring.org/project/019117 | 1.84.1       | 1.86.1       |     
     gsettings-desktop-schemas |  DISTRO  | https://release-monitoring.org/project/013139 | 45.0         | 51.0         |     
                           gsl |  DISTRO  | https://release-monitoring.org/project/001267 | 2.8          | 2.9          | ORPH
                         gssdp |  DISTRO  | https://release-monitoring.org/project/001262 | 1.6.4        | 1.6.6        |     
                      gst1-imx |  DISTRO  | https://release-monitoring.org/project/021846 | 0.13.1       | 2.2.0        |     
                gst1-interpipe |  DISTRO  | https://release-monitoring.org/project/021847 | v1.1.8       | 1.1.10       |     
                    gst1-shark |  DISTRO  | https://release-monitoring.org/project/021854 | v0.8.1       | 0.9.1        |     
                          gstd |  DISTRO  | https://release-monitoring.org/project/235022 | 0.15.2       | 0.16.0       |     
                        gtkmm3 |  DISTRO  | https://release-monitoring.org/project/311572 | 3.24.10      | 3.24.11      |     
                 gtksourceview |  DISTRO  | https://release-monitoring.org/project/007724 | 5.18.0       | 5.22.1       |     
                         guile |  DISTRO  | https://release-monitoring.org/project/001277 | 3.0.11       | 3.0.12       |     
                  gumbo-parser |  DISTRO  | https://release-monitoring.org/project/214990 | 0.13.2       | 0.14.1       |     
                         gupnp |  DISTRO  | https://release-monitoring.org/project/001281 | 1.6.9        | 1.6.10       |     
                      gupnp-av |  DISTRO  | https://release-monitoring.org/project/001282 | 0.14.4       | 0.14.5       |     
                   gupnp-tools |  DISTRO  | https://release-monitoring.org/project/001284 | 0.12.2       | 0.12.4       |     
                    gutenprint |  DISTRO  | https://release-monitoring.org/project/001285 | 5.2.14       | 5.3.5        | ORPH
                          gvfs |  DISTRO  | https://release-monitoring.org/project/005496 | 1.57.2       | 1.62.0       | ORPH
                       haproxy |  DISTRO  | https://release-monitoring.org/project/001298 | 3.4.9        | 3.5.2        |     
                       haveged |  DISTRO  | https://release-monitoring.org/project/011695 | 1.9.21       | 1.9.27       |     
                        hidapi |  DISTRO  | https://release-monitoring.org/project/005594 | 0.15.0       | 0.16.0       | ORPH
                       highway |  DISTRO  | https://release-monitoring.org/project/205809 | 1.3.0        | 1.4.0        |     
                       hiredis |  DISTRO  | https://release-monitoring.org/project/001318 | 1.3.0        | 1.5.1        |     
                         hplip |  DISTRO  | https://release-monitoring.org/project/001327 | 3.17.10      | 3.26.10      | ORPH
                      httpdate |  GUESS   | https://release-monitoring.org/project/138170 | 1.0.2        | 1.0.4        |     
                        hwdata |  DISTRO  | https://release-monitoring.org/project/005387 | 0.412        | 0.414        | ORPH
                         hwloc |  DISTRO  | https://release-monitoring.org/project/013501 | 2.12.2       | 2.16.0       |     
                          i2pd |  DISTRO  | https://release-monitoring.org/project/021355 | 2.61.0       | 3.0.0.1      |     
                           icu |  DISTRO  | https://release-monitoring.org/project/016134 | 78.2         | 79.1         | ORPH
                      ifupdown |  DISTRO  | https://release-monitoring.org/project/021673 | 0.8.44       | 0.8.45+nmu1  | ORPH
                  igh-ethercat |  DISTRO  | https://release-monitoring.org/project/021674 | 1.6.13       | 1.7.0        |     
                 ima-evm-utils |  DISTRO  | https://release-monitoring.org/project/019247 | 1.6.2        | 1.7          |     
                   imagemagick |  DISTRO  | https://release-monitoring.org/project/001372 | 7.1.2-36     | 7.1.2-39     |     
                        imlib2 |  DISTRO  | https://release-monitoring.org/project/021676 | 1.12.7       | 1.13.0       |     
                 inotify-tools |  DISTRO  | https://release-monitoring.org/project/008864 | 3.20.2.2     | 4.26.318     | ORPH
                  intel-gmmlib |  DISTRO  | https://release-monitoring.org/project/020342 | 22.10.2      | 22.11.0      |     
              intel-vpl-gpu-rt |  DISTRO  | https://release-monitoring.org/project/372126 | 26.4.4       | 26.4.5       |     
                        iodine |  DISTRO  | https://release-monitoring.org/project/001386 | 0.8.0        | 0.9.1        | ORPH
                        ipcalc |  DISTRO  | https://release-monitoring.org/project/007555 | 1.0.3        | 1.2.1        | ORPH
                         iperf |  DISTRO  | https://release-monitoring.org/project/001388 | 2.2.1        | 2.2.2        | ORPH
                        iperf3 |  DISTRO  | https://release-monitoring.org/project/001389 | 3.22         | 3.22.2       | ORPH
                      ipmiutil |  DISTRO  | https://release-monitoring.org/project/001391 | 3.1.9        | 3.2.3        | ORPH
                      iproute2 |  DISTRO  | https://release-monitoring.org/project/001392 | 7.3.0        | 7.4.0        |     
                           isl |  DISTRO  | https://release-monitoring.org/project/013286 | 0.27         | 0.28.1       | ORPH
                 janus-gateway |  DISTRO  | https://release-monitoring.org/project/015715 | 1.4.1        | 1.4.7        |     
                        jasper |  DISTRO  | https://release-monitoring.org/project/001421 | 4.2.9        | 4.3.0        |     
                      jemalloc |  DISTRO  | https://release-monitoring.org/project/001441 | 5.3.1        | 5.4.0        |     
         jitterentropy-library |  DISTRO  | https://release-monitoring.org/project/029701 | 3.6.3        | 3.7.0        | ORPH
                           joe |  DISTRO  | https://release-monitoring.org/project/001467 | 4.6          | 4.8          | ORPH
                          jose |  DISTRO  | https://release-monitoring.org/project/011761 | 15           | 16           |     
                    jpeg-turbo |  DISTRO  | https://release-monitoring.org/project/001648 | 3.2.1        | 3.2.2        |     
                       jwt-cpp |  DISTRO  | https://release-monitoring.org/project/388041 | 0.7.2        | 0.7.3        |     
                    keepalived |  DISTRO  | https://release-monitoring.org/project/001504 | 2.2.8        | 2.4.3        |     
       kf5-extra-cmake-modules |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
               kf5-kcoreaddons |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
           kf5-modemmanager-qt |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
         kf5-networkmanager-qt |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
                  kompexsqlite |  DISTRO  | https://release-monitoring.org/project/021462 | 1.12.15      | 1.13.15      | ORPH
                   ksmbd-tools |  DISTRO  | https://release-monitoring.org/project/241856 | 3.5.2        | 3.5.7        |     
                       kvazaar |  DISTRO  | https://release-monitoring.org/project/012418 | 2.2.0        | 2.3.2        |     
                          kyua |  DISTRO  | https://release-monitoring.org/project/016901 | 0.13         | 0.16.0       | ORPH
                          lame |  DISTRO  | https://release-monitoring.org/project/012523 | 3.100        | 4.1          |     
                           lft |  DISTRO  | https://release-monitoring.org/project/021863 | 3.91         | 4.03         | ORPH
                   libapparmor |  DISTRO  | https://release-monitoring.org/project/094819 | 4.1.8        | 5.0.2        |     
                    libarchive |  DISTRO  | https://release-monitoring.org/project/001558 | 3.8.11       | 3.8.12       |     
                        libbpf |  DISTRO  | https://release-monitoring.org/project/141355 | 1.6.2        | 1.8.0        |     
                libcamera-apps |  DISTRO  | https://release-monitoring.org/project/328456 | 1.14.0       | 1.15.0       |     
                     libcap-ng |  DISTRO  | https://release-monitoring.org/project/001570 | 0.9.6        | 1.0          |     
                     libcodec2 |  DISTRO  | https://release-monitoring.org/project/014605 | 1.2.0        | 1.3.0        |     
                        libcue |  DISTRO  | https://release-monitoring.org/project/001585 | 2.3.0        | 2.4.4        |     
                    libdeflate |  DISTRO  | https://release-monitoring.org/project/242778 | 1.26         | 1.27         |     
                        libdex |  DISTRO  | https://release-monitoring.org/project/328356 | 1.0.0        | 1.2.1        |     
                       libdnet |  DISTRO  | https://release-monitoring.org/project/006308 | 1.18.0       | 1.18.3       | ORPH
                       libebml |  DISTRO  | https://release-monitoring.org/project/007879 | 1.4.5        | 1.4.7        |     
                      libecoli |  DISTRO  | https://release-monitoring.org/project/375859 | 0.11.3       | 0.11.9       |     
                      libevdev |  DISTRO  | https://release-monitoring.org/project/020540 | 1.13.5       | 1.14.0       |     
                   libfastjson |  DISTRO  | https://release-monitoring.org/project/012043 | 0.99.9.1     | 1.2609.0     |     
                       libfcgi |  DISTRO  | https://release-monitoring.org/project/059392 | 2.4.7        | 2.4.11       | ORPH
                         libfm |  DISTRO  | https://release-monitoring.org/project/008794 | 1.3.2        | 1.4.1        | ORPH
                   libfm-extra |  DISTRO  | https://release-monitoring.org/project/008794 | 1.3.2        | 1.4.1        | ORPH
                       libgeos |  DISTRO  | https://release-monitoring.org/project/013493 | 3.15.0       | 3.15.1       |     
                       libgit2 |  DISTRO  | https://release-monitoring.org/project/001627 | 1.9.7        | 2.0.0        |     
                       libglfw |  DISTRO  | https://release-monitoring.org/project/001180 | 3.4          | 3.5.1        | ORPH
                      libglib2 |  DISTRO  | https://release-monitoring.org/project/010024 | 2.90.2       | 2.90.3       |     
                  libgpg-error |  DISTRO  | https://release-monitoring.org/project/001628 | 1.61         | 1.62         | ORPH
                      libgpgme |  DISTRO  | https://release-monitoring.org/project/001239 | 1.24.3       | 2.3.1        | ORPH
                      libgpiod |  GUESS   | https://release-monitoring.org/project/020640 | 1.6.5        | 2.3.2        | ORPH
                      libgsasl |  DISTRO  | https://release-monitoring.org/project/001563 | 2.2.4        | 2.2.5        | ORPH
                        libgsm |  DISTRO  | https://release-monitoring.org/project/012587 | 1.0.23       | 1.0.24       | ORPH
                       libgtk3 |  DISTRO  | https://release-monitoring.org/project/311549 | 3.24.51      | 3.24.52      |     
                       libgtk4 |  DISTRO  | https://release-monitoring.org/project/013942 | 4.24.1       | 4.24.2       | ORPH
                        libhtp |  DISTRO  | https://release-monitoring.org/project/001632 | 0.5.51       | 0.5.53       |     
                 libhttpserver |  DISTRO  | https://release-monitoring.org/project/021934 | 2.0.1        | 2.0.2        |     
                      libiconv |  DISTRO  | https://release-monitoring.org/project/010656 | 1.19         | 1.19.1       | ORPH
                        libidn |  DISTRO  | https://release-monitoring.org/project/001639 | 1.43         | 1.44         |     
                   libiec61850 |  DISTRO  | https://release-monitoring.org/project/141617 | 1.6.1        | 1.6.3        |     
                        libiio |  DISTRO  | https://release-monitoring.org/project/015689 | 0.26         | 1.0.0        |     
                  libimxvpuapi |  DISTRO  | https://release-monitoring.org/project/021479 | 0.10.3       | 2.3.0        |     
                      libinput |  DISTRO  | https://release-monitoring.org/project/005781 | 1.31.3       | 1.33.1       | ORPH
                      libiscsi |  DISTRO  | https://release-monitoring.org/project/010862 | 1.20.0       | 1.20.3       | ORPH
                        libite |  DISTRO  | https://release-monitoring.org/project/017367 | 2.6.2        | 2.7.0        |     
                       libjcat |  DISTRO  | https://release-monitoring.org/project/229583 | 0.2.3        | 0.2.6        |     
                        libjxl |  DISTRO  | https://release-monitoring.org/project/232764 | 0.11.2       | 0.13.0       |     
                         libks |  DISTRO  | https://release-monitoring.org/project/241898 | 2.0.11       | 2.1.0        | ORPH
                       libksba |  DISTRO  | https://release-monitoring.org/project/001649 | 1.8.1        | 1.9.2        | ORPH
                     liblinear |  DISTRO  | https://release-monitoring.org/project/021363 | 2.49         | 250          |     
                    liblogging |  DISTRO  | https://release-monitoring.org/project/001654 | 1.0.6        | 1.0.8        | ORPH
                   libmatroska |  DISTRO  | https://release-monitoring.org/project/001657 | 1.7.1        | 1.7.2        |     
                  libmaxminddb |  DISTRO  | https://release-monitoring.org/project/007470 | 1.10.0       | 1.14.1       |     
                         libmd |  DISTRO  | https://release-monitoring.org/project/015525 | 1.1.0        | 1.3.0        |     
                       libmdbx |  DISTRO  | https://release-monitoring.org/project/141559 | 0.13.12      | 0.14.4       |     
                  libmemcached |  DISTRO  | https://release-monitoring.org/project/005412 | 1.1.4        | 1.2.0        | ORPH
                  libminiupnpc |  DISTRO  | https://release-monitoring.org/project/001986 | 2.3.3        | 2.3.5        |     
                libmodsecurity |  DISTRO  | https://release-monitoring.org/project/068638 | 3.0.17       | 3.0.19       |     
                  libmpdclient |  DISTRO  | https://release-monitoring.org/project/021364 | 2.23         | 2.28         |     
                   libnetconf2 |  DISTRO  | https://release-monitoring.org/project/031639 | 3.7.10       | 4.8.2        |     
                        libnfs |  DISTRO  | https://release-monitoring.org/project/007325 | 7.0.1        | 8.1.0        | ORPH
                     libnpupnp |  DISTRO  | https://release-monitoring.org/project/075209 | 6.3.0        | 6.3.3        |     
                       libnvme |  DISTRO  | https://release-monitoring.org/project/242763 | 1.17         | 1.17.1       |     
                        libodb |  DISTRO  | https://release-monitoring.org/project/001687 | 2.4.0        | 2.6.0        | ORPH
                  libodb-boost |  DISTRO  | https://release-monitoring.org/project/001688 | 2.4.0        | 2.6.0        |     
                  libodb-mysql |  DISTRO  | https://release-monitoring.org/project/001689 | 2.4.0        | 2.6.0        |     
                  libodb-pgsql |  DISTRO  | https://release-monitoring.org/project/001690 | 2.4.0        | 2.6.0        | ORPH
                    libopenmpt |  DISTRO  | https://release-monitoring.org/project/141468 | 0.7.13       | 0.8.11       |     
                    libopenssl |  DISTRO  | https://release-monitoring.org/project/002566 | 3.5.10       | 4.1.1        |     
                      libosip2 |  DISTRO  | https://release-monitoring.org/project/015135 | 5.3.1        | 5.3.2        |     
                     libostree |  DISTRO  | https://release-monitoring.org/project/010899 | 2023.8       | 2026.8       |     
                  libpciaccess |  DISTRO  | https://release-monitoring.org/project/001703 | 0.19         | 0.19.1       |     
                       libpeas |  DISTRO  | https://release-monitoring.org/project/006871 | 1.32.0       | 2.2.1        | ORPH
                       libpfm4 |  DISTRO  | https://release-monitoring.org/project/021491 | 4.13.0       | 4.14.1       |     
                      libpjsip |  DISTRO  | https://release-monitoring.org/project/015701 | 2.17         | 2.18         |     
                      libplist |  DISTRO  | https://release-monitoring.org/project/011675 | 2.7.0        | 2.9.1        | ORPH
                       libpqxx |  DISTRO  | https://release-monitoring.org/project/021367 | 7.10.7       | 8.0.2        |     
                        libpri |  DISTRO  | https://release-monitoring.org/project/011042 | 1.6.0        | 1.6.1        | ORPH
                  libpwquality |  DISTRO  | https://release-monitoring.org/project/015580 | 1.4.5        | 1.5.0        |     
                         libqb |  DISTRO  | https://release-monitoring.org/project/009399 | 2.0.8        | 2.0.10       |     
                        libraw |  DISTRO  | https://release-monitoring.org/project/001709 | 0.21.4       | 0.22.3       |     
                       librelp |  DISTRO  | https://release-monitoring.org/project/001713 | 1.11.0       | 2.0.0        |     
                       librsvg |  DISTRO  | https://release-monitoring.org/project/005420 | 2.50.9       | 2.63.5       |     
                       librtas |  DISTRO  | https://release-monitoring.org/project/010717 | 2.0.5        | 2.0.7        | ORPH
                    libseccomp |  DISTRO  | https://release-monitoring.org/project/013823 | 2.6.1        | 2.6.2        | ORPH
                     libsecret |  DISTRO  | https://release-monitoring.org/project/013150 | 0.20.5       | 0.21.8.2     | ORPH
                    libselinux |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       |     
                   libsemanage |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       |     
                      libsepol |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       |     
                     libserial |  DISTRO  | https://release-monitoring.org/project/021368 | 1.0.0        | 1.1.1        |     
                       libsigc |  DISTRO  | https://release-monitoring.org/project/007961 | 3.4.0        | 3.8.1        |     
                      libsigc2 |  DISTRO  | https://release-monitoring.org/project/311642 | 2.12.1       | 2.12.2       |     
                    libsigsegv |  DISTRO  | https://release-monitoring.org/project/001722 | 2.14         | 2.16         |     
                       libsolv |  DISTRO  | https://release-monitoring.org/project/007908 | 0.7.35       | 0.7.42       |     
                      libsoup3 |  DISTRO  | https://release-monitoring.org/project/011483 | 3.7.3        | 3.8.2        |     
               libspatialindex |  DISTRO  | https://release-monitoring.org/project/004864 | 1.9.3        | 2.1.0        |     
                       libspdm |  DISTRO  | https://release-monitoring.org/project/369161 | 3.8.2        | 4.0.0        |     
                        libssh |  DISTRO  | https://release-monitoring.org/project/001729 | 0.12.1       | 0.12.2       | ORPH
                     libtalloc |  DISTRO  | https://release-monitoring.org/project/001733 | 2.4.4        | 2.6.0        |     
                       libtool |  DISTRO  | https://release-monitoring.org/project/001741 | 2.5.4        | 2.6.2        | ORPH
                    libtorrent |  DISTRO  | https://release-monitoring.org/project/001742 | 0.15.3       | 0.16.32      | ORPH
          libtorrent-rasterbar |  GUESS   | https://release-monitoring.org/project/004166 | 2.1.1        | 2.1.3        |     
                       libtpms |  GUESS   | https://release-monitoring.org/project/116460 | 0.10.2       | 0.10.3       |     
                   libubootenv |  DISTRO  | https://release-monitoring.org/project/020618 | 0.3.7        | 0.3.8        |     
                        libucl |  DISTRO  | https://release-monitoring.org/project/021371 | 0.8.2        | 0.10.0       |     
                   libucontext |  DISTRO  | https://release-monitoring.org/project/017085 | 1.3.3        | 1.5.2        |     
                        libuev |  DISTRO  | https://release-monitoring.org/project/125327 | 2.4.1        | 3.0.0        |     
                       libupnp |  DISTRO  | https://release-monitoring.org/project/021315 | 1.14.25      | 22.5.0       |     
                      libupnpp |  DISTRO  | https://release-monitoring.org/project/015849 | 1.0.3        | 1.0.5        | ORPH
                       liburcu |  DISTRO  | https://release-monitoring.org/project/007134 | 0.15.6       | 0.15.7       |     
                      liburing |  DISTRO  | https://release-monitoring.org/project/230185 | 2.12         | 2.15         |     
                       libvips |  DISTRO  | https://release-monitoring.org/project/005097 | 8.18.0       | 8.19.0       |     
                       libvirt |  DISTRO  | https://release-monitoring.org/project/013830 | 7.10.0       | 12.10.0      |     
                        libvpl |  DISTRO  | https://release-monitoring.org/project/242664 | 2.17.0       | 2.18.0       |     
                        libvpx |  DISTRO  | https://release-monitoring.org/project/011083 | 1.16.0       | 1.17.0       |     
                  libxkbcommon |  DISTRO  | https://release-monitoring.org/project/001780 | 1.9.2        | 1.13.3       |     
            libxml-parser-perl |  DISTRO  | https://release-monitoring.org/project/003531 | 2.47         | 2.61         |     
                       libxmlb |  GUESS   | https://release-monitoring.org/project/179028 | 0.3.29       | 0.3.30       |     
                      libxmlpp |  DISTRO  | https://release-monitoring.org/project/011129 | 5.2.0        | 5.6.1        | ORPH
                       libyaml |  DISTRO  | https://release-monitoring.org/project/001800 | 0.2.5        | 0.2.7        | ORPH
                       libyang |  DISTRO  | https://release-monitoring.org/project/018554 | 3.13.6       | 6.5.2        |     
                   libyang-cpp |  DISTRO  | https://release-monitoring.org/project/388240 | 4            | 12           |     
                    libzenoh-c |  DISTRO  | https://release-monitoring.org/project/372354 | 1.2.1        | 1.10.2       |     
                 libzenoh-pico |  DISTRO  | https://release-monitoring.org/project/369957 | 1.2.1        | 1.10.2       |     
                        libzip |  DISTRO  | https://release-monitoring.org/project/010649 | 1.11.4       | 1.12.1       | ORPH
                          lilv |  DISTRO  | https://release-monitoring.org/project/001818 | 0.24.12      | 0.28.0       |     
                linux-firmware |  DISTRO  | https://release-monitoring.org/project/141464 | 20261124     | 20261224     |     
             linuxconsoletools |  DISTRO  | https://release-monitoring.org/project/001827 | 1.8.1        | 1.9.0        | ORPH
                    liquid-dsp |  DISTRO  | https://release-monitoring.org/project/014535 | 1.6.0        | 1.8.4        |     
                       live555 |  DISTRO  | https://release-monitoring.org/project/012414 | 2025.10.13   | 2026.12.27   | ORPH
                  lksctp-tools |  DISTRO  | https://release-monitoring.org/project/021497 | 1.0.19       | 1.0.21       | ORPH
                         lldpd |  DISTRO  | https://release-monitoring.org/project/014019 | 1.0.22       | 1.0.23       | ORPH
                          lmdb |  DISTRO  | https://release-monitoring.org/project/006974 | 0.9.35       | 1.0.4        | ORPH
                lockfile-progs |  DISTRO  | https://release-monitoring.org/project/010135 | 0.1.19       | 0.2.0        | ORPH
                     log4cplus |  DISTRO  | https://release-monitoring.org/project/001835 | 2.1.0        | 2.2.1        | ORPH
                       log4cpp |  DISTRO  | https://release-monitoring.org/project/021499 | 1.1.4        | 1.1.6        |     
                       log4cxx |  DISTRO  | https://release-monitoring.org/project/015330 | 1.7.0        | 2.0.0        |     
                        log4qt |  DISTRO  | https://release-monitoring.org/project/180409 | 1.5.1        | 2.0.1        |     
                         lrzip |  DISTRO  | https://release-monitoring.org/project/001842 | 0.651        | 0.660        |     
                        lsscsi |  DISTRO  | https://release-monitoring.org/project/001845 | 0.32         | 0.33         |     
              lttng-babeltrace |  DISTRO  | https://release-monitoring.org/project/000155 | 1.5.7        | 1.5.11       |     
                   lttng-tools |  DISTRO  | https://release-monitoring.org/project/007136 | 2.16.0       | 2.16.1       |     
                           lua |  DISTRO  | https://release-monitoring.org/project/001847 | 5.1.5        | 5.5.1        |     
                lua-resty-http |  DISTRO  | https://release-monitoring.org/project/013887 | 0.15-0       | 0.18.0       |     
                      lua-zlib |  GUESS   | https://release-monitoring.org/project/380938 | 1.3-0        | 1.4          |     
                      luaposix |  DISTRO  | https://release-monitoring.org/project/011729 | 37.0         | 39           |     
                     luasyslog |  DISTRO  | https://release-monitoring.org/project/141620 | 2.2.2        | 2.3.0        |     
                         lutok |  DISTRO  | https://release-monitoring.org/project/021509 | 0.4          | 0.7.2        | ORPH
                           luv |  DISTRO  | https://release-monitoring.org/project/021510 | 1.53.0-0     | 1.53.0-1     | ORPH
                          lvm2 |  DISTRO  | https://release-monitoring.org/project/005354 | 2.03.31      | 2.03.44      | ORPH
                           lxc |  DISTRO  | https://release-monitoring.org/project/001860 | 6.0.6        | 7.0.0        |     
                          lynx |  DISTRO  | https://release-monitoring.org/project/001863 | 2.9.2        | 2.9.3        |     
                           lz4 |  DISTRO  | https://release-monitoring.org/project/001865 | 1.10.0       | 1.12.0       | ORPH
                         lzlib |  DISTRO  | https://release-monitoring.org/project/021513 | 0.4.1.53-4   | 0.4.3        |     
                    lzma-alone |  DISTRO  | https://release-monitoring.org/project/145824 | 9.22         | 26.06        | ORPH
                  makedumpfile |  DISTRO  | https://release-monitoring.org/project/131396 | 1.7.8        | 1.8.0        |     
                       mariadb |  DISTRO  | https://release-monitoring.org/project/001887 | 10.11.18     | 13.2.1       |     
              matchbox-desktop |  DISTRO  | https://release-monitoring.org/project/235369 | 0.9.1        | 2.0          | ORPH
                         matio |  DISTRO  | https://release-monitoring.org/project/001893 | 1.5.26       | 1.5.30       |     
                          mawk |  DISTRO  | https://release-monitoring.org/project/001953 | 1.3.4-202... | 1.3.4-202... |     
                       mbedtls |  DISTRO  | https://release-monitoring.org/project/013824 | 3.6.7        | 4.3.0        |     
                        mbpfan |  DISTRO  | https://release-monitoring.org/project/115980 | 2.4.0        | 2.5.0        |     
                        mbpoll |  DISTRO  | https://release-monitoring.org/project/368619 | 1.5.2        | 1.5.6        |     
                       mbuffer |  DISTRO  | https://release-monitoring.org/project/015518 | 20220418     | 20261024     |     
                        mcelog |  DISTRO  | https://release-monitoring.org/project/008093 | 210          | 214          |     
                         mdevd |  DISTRO  | https://release-monitoring.org/project/016553 | 0.1.6.5      | 0.1.8.2      |     
                     memcached |  DISTRO  | https://release-monitoring.org/project/001965 | 1.6.45       | 1.6.47       | ORPH
                     memtest86 |  DISTRO  | https://release-monitoring.org/project/001966 | 8.00         | 9.20         |     
                    menu-cache |  DISTRO  | https://release-monitoring.org/project/001968 | 1.1.0        | 1.1.1        | ORPH
                         meson |  DISTRO  | https://release-monitoring.org/project/006472 | 1.12.1       | 1.13.1       |     
                      mfgtools |  DISTRO  | https://release-monitoring.org/project/021519 | 0.02         | 2.8.0        |     
                            mg |  DISTRO  | https://release-monitoring.org/project/131079 | 4.7          | 5.0          |     
microchip-hss-payload-gener... |  DISTRO  | https://release-monitoring.org/project/368767 | 2024.06      | 2026.10      |     
                   micropython |  DISTRO  | https://release-monitoring.org/project/010539 | 1.28.0       | 1.29.0       |     
                      minetest |  DISTRO  | https://release-monitoring.org/project/001978 | 5.6.1        | 5.18.1       |     
                 minetest-game |  DISTRO  | https://release-monitoring.org/project/021522 | 5.6.1        | 5.8.0        |     
                     minissdpd |  DISTRO  | https://release-monitoring.org/project/057838 | 1.6.0        | 1.6.1        |     
                       minizip |  DISTRO  | https://release-monitoring.org/project/301509 | 4.0.3        | 4.2.2        |     
                        moarvm |  DISTRO  | https://release-monitoring.org/project/021100 | 2024.12      | 2026.12      |     
mobile-broadband-provider-info |  DISTRO  | https://release-monitoring.org/project/010267 | 20251101     | 20261111     | ORPH
                 moby-buildkit |  DISTRO  | https://release-monitoring.org/project/020836 | 0.11.6       | 0.35.2       |     
                  modsecurity2 |  DISTRO  | https://release-monitoring.org/project/068638 | 2.9.12       | 3.0.19       |     
                       mokutil |  DISTRO  | https://release-monitoring.org/project/246006 | 0.7.2        | 0.7.3        |     
                         monit |  DISTRO  | https://release-monitoring.org/project/005483 | 6.0.0        | 6.1.0        |     
                          mono |  DISTRO  | https://release-monitoring.org/project/006360 | 6.12.0.182   | 6.14.1       |     
                         mp4v2 |  DISTRO  | https://release-monitoring.org/project/098413 | 2.1.3        | 2.1.4        | ORPH
                       mpd-mpc |  DISTRO  | https://release-monitoring.org/project/009784 | 0.35         | 0.36         |     
                        mpg123 |  DISTRO  | https://release-monitoring.org/project/012413 | 1.33.7       | 1.34.1       |     
                           mpv |  DISTRO  | https://release-monitoring.org/project/005348 | 0.40.0       | 0.42.0       |     
                       msgpack |  DISTRO  | https://release-monitoring.org/project/012278 | 7.0.0        | 9.0.0        |     
                           mtr |  DISTRO  | https://release-monitoring.org/project/002029 | 0.95         | 0.97         | ORPH
                      multicat |  DISTRO  | https://release-monitoring.org/project/021734 | 2.3          | 2.4          | ORPH
               multipath-tools |  DISTRO  | https://release-monitoring.org/project/000424 | 0.9.8        | 0.15.1       |     
                         mupdf |  DISTRO  | https://release-monitoring.org/project/002034 | 1.23.9       | 1.28.7       |     
                          mutt |  DISTRO  | https://release-monitoring.org/project/002035 | 2.4.1        | 2.5.0        |     
                       mxt-app |  DISTRO  | https://release-monitoring.org/project/373381 | 1.45         | 1.53         |     
                          nano |  DISTRO  | https://release-monitoring.org/project/002046 | 9.2          | 9.4          | ORPH
                       nanomsg |  DISTRO  | https://release-monitoring.org/project/014540 | 1.2.2        | 1.3.0        |     
                          nasm |  DISTRO  | https://release-monitoring.org/project/002048 | 2.16.03      | 3.02         | ORPH
                           nbd |  DISTRO  | https://release-monitoring.org/project/002052 | 3.26.1       | 3.27.1       | ORPH
                          ncdu |  DISTRO  | https://release-monitoring.org/project/006045 | 1.22         | 2.13.0       |     
                         ncmpc |  DISTRO  | https://release-monitoring.org/project/002055 | 0.52         | 0.56         |     
                       ncurses |  DISTRO  | https://release-monitoring.org/project/002057 | 6.6-20251231 | 6.6-20261226 | ORPH
                         ndctl |  DISTRO  | https://release-monitoring.org/project/010381 | 85           | 86           |     
                         neard |  DISTRO  | https://release-monitoring.org/project/021866 | 0.19         | 0.20         |     
                       nerdctl |  DISTRO  | https://release-monitoring.org/project/242901 | 1.7.3        | 2.4.5        |     
                      netavark |  DISTRO  | https://release-monitoring.org/project/242639 | v1.17.1      | 2.1.0        | ORPH
                       netbird |  GUESS   | https://release-monitoring.org/project/383363 | 0.81.5       | 0.86.0       |     
                netcat-openbsd |  DISTRO  | https://release-monitoring.org/project/021534 | 1.234        | 1.239        | ORPH
                       netdata |  DISTRO  | https://release-monitoring.org/project/011046 | 1.37.1       | 2.13.1       |     
                       nethogs |  DISTRO  | https://release-monitoring.org/project/002065 | 0.8.8        | 0.9.0        |     
                       netifrc |  DISTRO  | https://release-monitoring.org/project/021917 | 0.7.3        | 0.7.14       |     
                     netopeer2 |  DISTRO  | https://release-monitoring.org/project/114978 | 2.4.5        | 2.8.31       |     
                       netsurf |  DISTRO  | https://release-monitoring.org/project/005386 | 3.10         | 3.11         | ORPH
                       nettest |  DISTRO  | https://release-monitoring.org/project/392517 | 2.1.3        | 2.2.0        |     
                        nettle |  DISTRO  | https://release-monitoring.org/project/002073 | 3.10.2       | 4.0          | ORPH
       network-manager-openvpn |  DISTRO  | https://release-monitoring.org/project/069977 | 1.12.0       | 1.12.5       |     
                       nghttp2 |  DISTRO  | https://release-monitoring.org/project/008651 | 1.71.0       | 1.72.0       | ORPH
                         nginx |  DISTRO  | https://release-monitoring.org/project/005413 | 1.30.8       | 1.30.9       | ORPH
             nginx-modsecurity |  DISTRO  | https://release-monitoring.org/project/068639 | 1.0.4        | 1.0.6        |     
                        ngircd |  DISTRO  | https://release-monitoring.org/project/002083 | 26.1         | 29           | ORPH
                           nim |  DISTRO  | https://release-monitoring.org/project/016496 | 2.2.12       | 2.4.4        |     
                          nmap |  DISTRO  | https://release-monitoring.org/project/002096 | 7.992        | 7.993        | ORPH
                    nodejs-bin |  DISTRO  | https://release-monitoring.org/project/008251 | 22.23.5      | 26.15.1      |     
                    nodejs-src |  DISTRO  | https://release-monitoring.org/project/008251 | 22.23.5      | 26.15.1      |     
                          noip |  DISTRO  | https://release-monitoring.org/project/021539 | 2.1.9        | 3.3.0        | ORPH
                          norm |  DISTRO  | https://release-monitoring.org/project/021540 | 1.5.8        | 1.5.9        | ORPH
                 nss-pam-ldapd |  DISTRO  | https://release-monitoring.org/project/021868 | 0.9.13       | 0.9.14       |     
                       ntfs-3g |  DISTRO  | https://release-monitoring.org/project/002504 | 2026.7.7     | 2026.12.17   | ORPH
                       nushell |  DISTRO  | https://release-monitoring.org/project/031106 | 0.108.0      | 0.118.0      | ORPH
                 nvidia-driver |  DISTRO  | https://release-monitoring.org/project/021843 | 390.151      | 390.157      | ORPH
               nvidia-modprobe |  DISTRO  | https://release-monitoring.org/project/141657 | 450.57       | 620.85.02    | ORPH
           nvidia-persistenced |  DISTRO  | https://release-monitoring.org/project/369496 | 580.95.05    | 620.85.02    |     
                          nvme |  DISTRO  | https://release-monitoring.org/project/009074 | 2.17         | 3.3          |     
                  oath-toolkit |  DISTRO  | https://release-monitoring.org/project/002515 | 2.6.14       | 2.6.16       |     
                        octave |  DISTRO  | https://release-monitoring.org/project/002528 | 11.1.0       | 11.3.0       |     
                           odb |  DISTRO  | https://release-monitoring.org/project/002531 | 2.4.0        | 2.6.0        | ORPH
                         ofono |  DISTRO  | https://release-monitoring.org/project/016859 | 2.18         | 2.19         |     
                          ogre |  DISTRO  | https://release-monitoring.org/project/033334 | v14.4.1      | 14.6.5       |     
                    open-iscsi |  DISTRO  | https://release-monitoring.org/project/010861 | 2.1.9        | 2.1.13       |     
                     open-isns |  DISTRO  | https://release-monitoring.org/project/009393 | 0.102        | 0.103        |     
                     open-lldp |  DISTRO  | https://release-monitoring.org/project/115714 | 1.1.1        | 1.2.0        |     
                     open62541 |  DISTRO  | https://release-monitoring.org/project/016896 | v1.5.10      | 1.5.11       | ORPH
                        openal |  DISTRO  | https://release-monitoring.org/project/008172 | 1.24.3       | 1.25.2       | ORPH
                  opencl-clhpp |  DISTRO  | https://release-monitoring.org/project/271141 | 2025.07.22   | 2026.12.21   |     
                opencl-headers |  DISTRO  | https://release-monitoring.org/project/223257 | 2025.07.22   | 2026.12.21   |     
             opencl-icd-loader |  DISTRO  | https://release-monitoring.org/project/378666 | 2025.07.22   | 2026.12.21   |     
                  opencore-amr |  DISTRO  | https://release-monitoring.org/project/021548 | 0.1.5        | 0.1.6        | ORPH
                       opencsd |  DISTRO  | https://release-monitoring.org/project/368613 | 1.8.1        | 1.9.0        |     
                       opencv4 |  DISTRO  | https://release-monitoring.org/project/006615 | 4.14.0       | 5.1.0        |     
                openfpgaloader |  DISTRO  | https://release-monitoring.org/project/241709 | 1.1.1        | 1.2.0        |     
                      openipmi |  DISTRO  | https://release-monitoring.org/project/002549 | 2.0.36       | 2.0.40       | ORPH
                      openldap |  DISTRO  | https://release-monitoring.org/project/002551 | 2.6.14       | 2.7.2        |     
                        openrc |  DISTRO  | https://release-monitoring.org/project/011687 | 0.56         | 0.64.4       |     
                    openresolv |  DISTRO  | https://release-monitoring.org/project/021551 | 3.13.2       | 3.17.4       | ORPH
                   openvmtools |  DISTRO  | https://release-monitoring.org/project/010998 | 13.1.0-25... | 13.1.10      |     
                          opkg |  DISTRO  | https://release-monitoring.org/project/059397 | 0.7.0        | 0.9.0        | ORPH
                           orc |  DISTRO  | https://release-monitoring.org/project/002573 | 0.4.41       | 0.4.44       | ORPH
                   paho-mqtt-c |  DISTRO  | https://release-monitoring.org/project/021375 | 1.3.16       | 1.3.17       |     
                 paho-mqtt-cpp |  DISTRO  | https://release-monitoring.org/project/021376 | 1.6.0        | 1.7.0        |     
                        pahole |  DISTRO  | https://release-monitoring.org/project/231624 | 1.31         | 1.32         |     
                          palo |  GUESS   | https://release-monitoring.org/project/389410 | 2.29         | 2.30         |     
                         pango |  DISTRO  | https://release-monitoring.org/project/011783 | 1.58.0       | 1.58.3       | ORPH
                       pangomm |  DISTRO  | https://release-monitoring.org/project/007958 | 2.50.1       | 2.58.0       |     
                   pangomm2_46 |  DISTRO  | https://release-monitoring.org/project/369412 | 2.46.4       | 2.46.5       |     
                    parprouted |  DISTRO  | https://release-monitoring.org/project/010309 | 0.7          | 0.65         | ORPH
                        parsec |  DISTRO  | https://release-monitoring.org/project/183223 | 1.4.1        | 1.5.0        |     
                      patchelf |  DISTRO  | https://release-monitoring.org/project/002598 | 0.13         | 0.19.3       | ORPH
                     pax-utils |  DISTRO  | https://release-monitoring.org/project/002601 | 1.3.7        | 1.3.11       | ORPH
                       pcmanfm |  DISTRO  | https://release-monitoring.org/project/002607 | 1.3.2        | 1.4.0        |     
                         pcre2 |  DISTRO  | https://release-monitoring.org/project/005832 | 10.49        | 10.50        | ORPH
                     pcsc-lite |  DISTRO  | https://release-monitoring.org/project/002611 | 2.5.2        | 2.5.5        | ORPH
                          pdbg |  DISTRO  | https://release-monitoring.org/project/021378 | 3.5          | 3.6          |     
                         pdfio |  GUESS   | https://release-monitoring.org/project/388057 | 1.6.6        | 1.6.7        |     
                      perftest |  DISTRO  | https://release-monitoring.org/project/017223 | 26.01.5      | 26.10.10     |     
                    perl-clone |  DISTRO  | https://release-monitoring.org/project/005875 | 0.51         | 0.53         |     
             perl-convert-asn1 |  DISTRO  | https://release-monitoring.org/project/002722 | 0.34         | 0.39         |     
             perl-cookie-baker |  DISTRO  | https://release-monitoring.org/project/013847 | 0.12         | 0.14         |     
                perl-crypt-cbc |  DISTRO  | https://release-monitoring.org/project/011930 | 2.33         | 3.07         |     
        perl-crypt-openssl-aes |  DISTRO  | https://release-monitoring.org/project/002743 | 0.02         | 0.23         |     
        perl-crypt-openssl-rsa |  DISTRO  | https://release-monitoring.org/project/002748 | 0.33         | 0.42         |     
                perl-data-dump |  DISTRO  | https://release-monitoring.org/project/006648 | 1.25         | 1.28         |     
             perl-data-optlist |  DISTRO  | https://release-monitoring.org/project/002769 | 0.114        | 0.115        |     
               perl-date-manip |  DISTRO  | https://release-monitoring.org/project/002785 | 7.00         | 7.01         |     
                perl-dbd-mysql |  DISTRO  | https://release-monitoring.org/project/002807 | 4.046        | 5.014        |     
                      perl-dbi |  DISTRO  | https://release-monitoring.org/project/002811 | 1.643        | 1.656        |     
                       perl-gd |  DISTRO  | https://release-monitoring.org/project/012660 | 2.77         | 2.92         |     
              perl-html-parser |  DISTRO  | https://release-monitoring.org/project/002967 | 3.86         | 3.87         |     
       perl-http-entity-parser |  DISTRO  | https://release-monitoring.org/project/013850 | 0.25         | 0.26         |     
           perl-image-exiftool |  DISTRO  | https://release-monitoring.org/project/006175 | 12.50        | 13.68        |     
            perl-io-socket-ssl |  DISTRO  | https://release-monitoring.org/project/006569 | 2.080        | 2.099        |     
                perl-mail-dkim |  DISTRO  | https://release-monitoring.org/project/011868 | 1.20240923   | 1.20261116   |     
               perl-mime-tools |  DISTRO  | https://release-monitoring.org/project/011809 | 5.519        | 5.524        |     
              perl-mojolicious |  DISTRO  | https://release-monitoring.org/project/005966 | 9.49         | 9.57         |     
               perl-mozilla-ca |  DISTRO  | https://release-monitoring.org/project/003136 | 20261020     | 20261204     |     
                  perl-net-dns |  DISTRO  | https://release-monitoring.org/project/003147 | 1.57         | 1.58         |     
               perl-net-ssleay |  DISTRO  | https://release-monitoring.org/project/006575 | 1.96         | 2.00         |     
                perl-path-tiny |  DISTRO  | https://release-monitoring.org/project/011962 | 0.150        | 0.152        |     
                    perl-plack |  DISTRO  | https://release-monitoring.org/project/006578 | 1.0054       | 1.0057       |     
                  perl-sys-cpu |  DISTRO  | https://release-monitoring.org/project/014338 | 0.52         | 0.61         |     
           perl-time-parsedate |  DISTRO  | https://release-monitoring.org/project/003469 | 2026.033     | 2026.0219    |     
                 perl-timedate |  DISTRO  | https://release-monitoring.org/project/003463 | 2.35         | 2.40         |     
                      perl-uri |  DISTRO  | https://release-monitoring.org/project/003485 | 5.37         | 5.40         |     
               perl-xml-libxml |  DISTRO  | https://release-monitoring.org/project/003527 | 2.0134       | 2.0213       |     
                      pinentry |  DISTRO  | https://release-monitoring.org/project/003643 | 1.3.2        | 1.3.3        | ORPH
                      pipewire |  DISTRO  | https://release-monitoring.org/project/057357 | 1.6.6        | 1.6.12       |     
                       pkgconf |  DISTRO  | https://release-monitoring.org/project/012753 | 2.3.0        | 3.0.11       | ORPH
                      pngquant |  DISTRO  | https://release-monitoring.org/project/003674 | 2.18.0       | 3.0.3        |     
                          poco |  DISTRO  | https://release-monitoring.org/project/005418 | 1.15.3       | 1.15.4       |     
                        podman |  DISTRO  | https://release-monitoring.org/project/093284 | v5.7.0       | 6.2.1        | ORPH
                          poke |  DISTRO  | https://release-monitoring.org/project/179926 | 3.0          | 5.0          | ORPH
               policycoreutils |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       | ORPH
                        polkit |  DISTRO  | https://release-monitoring.org/project/003682 | 126          | 128          |     
                       poppler |  DISTRO  | https://release-monitoring.org/project/003686 | 25.10.0      | 26.12.0      |     
                       postgis |  DISTRO  | https://release-monitoring.org/project/003694 | 3.7.0        | 3.7.1        |     
                    postgresql |  DISTRO  | https://release-monitoring.org/project/005601 | 18.7         | 19.0         |     
                         pound |  DISTRO  | https://release-monitoring.org/project/005436 | 4.17         | 4.25         | ORPH
                 powerpc-utils |  DISTRO  | https://release-monitoring.org/project/010715 | 1.3.13       | 1.3.15       | ORPH
                      powertop |  DISTRO  | https://release-monitoring.org/project/003702 | 2.15         | 2.16.1       |     
                     procps-ng |  DISTRO  | https://release-monitoring.org/project/003708 | 4.0.6        | 4.0.8        | ORPH
                         procs |  DISTRO  | https://release-monitoring.org/project/076458 | 0.14.10      | 0.14.12      |     
                          proj |  DISTRO  | https://release-monitoring.org/project/009463 | 9.9.0        | 9.9.1        |     
                       prosody |  DISTRO  | https://release-monitoring.org/project/003709 | 13.0.8       | 13.0.9       |     
                proxychains-ng |  DISTRO  | https://release-monitoring.org/project/006499 | 4.16         | 4.18         | ORPH
          pru-software-support |  DISTRO  | https://release-monitoring.org/project/021825 | v6.0.1       | 6.5.0        |     
                          ptpd |  GUESS   | https://release-monitoring.org/project/003726 | 1.1.0        | 2.3.1        | ORPH
                     pure-ftpd |  DISTRO  | https://release-monitoring.org/project/003731 | 1.0.54       | 1.0.55       |     
                python-aiocoap |  DISTRO  | https://release-monitoring.org/project/021243 | 0.4.17       | 0.4.18b1     |     
        python-aiohttp-remotes |  DISTRO  | https://release-monitoring.org/project/021248 | 1.3.0        | 1.4.0        |     
        python-annotated-types |  DISTRO  | https://release-monitoring.org/project/257625 | 0.8.0        | 0.9.0        |     
            python-apscheduler |  DISTRO  | https://release-monitoring.org/project/005641 | 3.11.3       | 3.11.4       |     
            python-argcomplete |  DISTRO  | https://release-monitoring.org/project/003773 | 3.9.1        | 3.9.3        |     
   python-argon2-cffi-bindings |  DISTRO  | https://release-monitoring.org/project/241938 | 25.1.0       | 26.2.0       |     
                python-asgiref |  DISTRO  | https://release-monitoring.org/project/018462 | 3.13.0       | 3.14.0       |     
               python-asyncssh |  DISTRO  | https://release-monitoring.org/project/017555 | 2.24.2       | 2.25.0       |     
               python-autobahn |  DISTRO  | https://release-monitoring.org/project/007015 | 26.11.2      | 26.12.1      |     
                 python-base58 |  DISTRO  | https://release-monitoring.org/project/063850 | 2.1.1        | 2.2.0        |     
               python-bitarray |  DISTRO  | https://release-monitoring.org/project/011014 | 3.12.5       | 3.13.0       |     
              python-bitstring |  DISTRO  | https://release-monitoring.org/project/014665 | 4.4.0        | 5.0.0        |     
                  python-boto3 |  DISTRO  | https://release-monitoring.org/project/029737 | 1.44.15      | 1.45.8       |     
               python-botocore |  DISTRO  | https://release-monitoring.org/project/008748 | 1.44.15      | 1.45.8       |     
                    python-can |  DISTRO  | https://release-monitoring.org/project/017873 | 4.6.1        | 4.7.0        |     
               python-cchardet |  DISTRO  | https://release-monitoring.org/project/014813 | 2.4.1        | 2.5.0        |     
                python-chardet |  DISTRO  | https://release-monitoring.org/project/003798 | 7.7.0        | 7.8.0        |     
                python-cheetah |  DISTRO  | https://release-monitoring.org/project/013246 | 3.2.6.post2  | 3.4.0        |     
                python-cramjam |  DISTRO  | https://release-monitoring.org/project/083464 | 2.14.0       | 2.15.1       |     
           python-cryptography |  DISTRO  | https://release-monitoring.org/project/005532 | 50.0.2       | 51.0.1       |     
              python-diskcache |  DISTRO  | https://release-monitoring.org/project/127457 | 5.6.3        | 5.6.4        |     
               python-docutils |  DISTRO  | https://release-monitoring.org/project/003849 | 0.23.1       | 0.23.2       |     
                 python-dotenv |  DISTRO  | https://release-monitoring.org/project/019788 | 1.2.4        | 1.2.5        |     
               python-engineio |  DISTRO  | https://release-monitoring.org/project/015064 | 4.15.2       | 4.16.1       |     
                python-esptool |  DISTRO  | https://release-monitoring.org/project/011619 | 5.4.0        | 5.7.0        |     
                python-fastapi |  DISTRO  | https://release-monitoring.org/project/047977 | 0.167.0      | 0.169.1      |     
               python-filelock |  DISTRO  | https://release-monitoring.org/project/011739 | 4.4.2        | 4.7.0        |     
            python-flask-babel |  DISTRO  | https://release-monitoring.org/project/020024 | 4.0.0        | 5.0.0        |     
            python-flatbuffers |  DISTRO  | https://release-monitoring.org/project/085010 | 25.9.23      | 26.12.11     |     
              python-flit-core |  DISTRO  | https://release-monitoring.org/project/044841 | 3.12.0       | 4.2.0        |     
                python-gobject |  DISTRO  | https://release-monitoring.org/project/013158 | 3.58.1       | 3.58.2       |     
        python-google-api-core |  DISTRO  | https://release-monitoring.org/project/025386 | 2.46.1       | 2.46.2       |     
            python-google-auth |  DISTRO  | https://release-monitoring.org/project/038039 | 2.63.5       | 2.63.7       |     
                 python-grpcio |  DISTRO  | https://release-monitoring.org/project/018429 | 1.86.0       | 1.86.1       |     
      python-grpcio-reflection |  DISTRO  | https://release-monitoring.org/project/030542 | 1.86.0       | 1.86.1       |     
              python-httpcore2 |  DISTRO  | https://release-monitoring.org/project/392784 | 2.17.0       | 2.18.2       |     
                 python-httpx2 |  DISTRO  | https://release-monitoring.org/project/390460 | 2.17.0       | 2.18.3       |     
                 python-hwdata |  DISTRO  | https://release-monitoring.org/project/011771 | 2.4.1        | 2.4.3-1      |     
             python-hyperframe |  DISTRO  | https://release-monitoring.org/project/019035 | 6.1.0        | 6.2.1        |     
                   python-idna |  DISTRO  | https://release-monitoring.org/project/005487 | 3.21         | 3.22         |     
                  python-iwlib |  DISTRO  | https://release-monitoring.org/project/051611 | 1.7.0        | 1.8.0        |     
                     python-jc |  DISTRO  | https://release-monitoring.org/project/028963 | 1.26.3       | 1.27.0       |     
                python-libyang |  DISTRO  | https://release-monitoring.org/project/035917 | 3.3.0        | 5.1.0        |     
               python-markdown |  DISTRO  | https://release-monitoring.org/project/003916 | 3.11.4       | 3.11.5       |     
         python-markdown-it-py |  DISTRO  | https://release-monitoring.org/project/088959 | 4.3.0        | 4.4.0        |     
            python-marshmallow |  DISTRO  | https://release-monitoring.org/project/008079 | 4.3.1        | 4.4.0        |     
                python-maturin |  DISTRO  | https://release-monitoring.org/project/042653 | 1.16.0       | 1.17.1       |     
        python-mdit-py-plugins |  DISTRO  | https://release-monitoring.org/project/149444 | 0.7.0        | 0.8.0        |     
                 python-memray |  DISTRO  | https://release-monitoring.org/project/267110 | 1.19.1       | 1.21.0       |     
              python-ml-dtypes |  DISTRO  | https://release-monitoring.org/project/330555 | 0.5.4        | 0.7.0        |     
         python-more-itertools |  DISTRO  | https://release-monitoring.org/project/012201 | 11.1.0       | 11.2.1       |     
                   python-mpd2 |  DISTRO  | https://release-monitoring.org/project/019721 | 3.1.1        | 3.1.2        |     
              python-multidict |  DISTRO  | https://release-monitoring.org/project/011132 | 7.2.1        | 7.3.0        |     
              python-multipart |  DISTRO  | https://release-monitoring.org/project/018463 | 0.0.34       | 0.0.37       |     
                   python-mypy |  DISTRO  | https://release-monitoring.org/project/008453 | 1.19.1       | 2.5.0        |     
                  python-numpy |  DISTRO  | https://release-monitoring.org/project/002509 | 2.4.0        | 2.5.5        |     
          python-opcua-asyncio |  DISTRO  | https://release-monitoring.org/project/131612 | 2.2.0        | 3.0.1        |     
      python-opentelemetry-api |  DISTRO  | https://release-monitoring.org/project/035147 | 1.46.1       | 1.46.2       |     
              python-paho-mqtt |  DISTRO  | https://release-monitoring.org/project/006084 | 2.1.0        | 2.2.0        |     
              python-periphery |  DISTRO  | https://release-monitoring.org/project/021705 | 2.4.2        | 2.5.0        |     
           python-platformdirs |  DISTRO  | https://release-monitoring.org/project/200932 | 4.14.10      | 4.16.0       |     
                  python-pydal |  DISTRO  | https://release-monitoring.org/project/021582 | 20260520.0   | 20261226.0   |     
               python-pydantic |  DISTRO  | https://release-monitoring.org/project/039654 | 2.14.2       | 2.14.4       |     
          python-pydantic-core |  DISTRO  | https://release-monitoring.org/project/273695 | 2.50.2       | 2.50.5       |     
               python-pygments |  DISTRO  | https://release-monitoring.org/project/003986 | 2.21.0       | 2.21.1       |     
               python-pymodbus |  DISTRO  | https://release-monitoring.org/project/015600 | 3.16.3       | 3.17.0       |     
                python-pymupdf |  DISTRO  | https://release-monitoring.org/project/017320 | 1.23.22      | 2.3          |     
              python-pyopenssl |  DISTRO  | https://release-monitoring.org/project/005535 | 26.4.0       | 26.5.1       |     
              python-pyparsing |  DISTRO  | https://release-monitoring.org/project/003756 | 3.3.3        | 3.3.4        |     
                  python-pypng |  DISTRO  | https://release-monitoring.org/project/006706 | 0.20220715.0 | 0.20250521.0 |     
                  python-pyqt5 |  DISTRO  | https://release-monitoring.org/project/020104 | 5.15.6       | 5.15.13      |     
              python-pyqt5-sip |  DISTRO  | https://release-monitoring.org/project/025847 | 12.20.1      | 12.20.2      |     
               python-pyroute2 |  DISTRO  | https://release-monitoring.org/project/020081 | 0.9.7        | 0.9.8        |     
                 python-pysnmp |  DISTRO  | https://release-monitoring.org/project/012027 | 7.1.35       | 7.1.38       |     
                 python-pyyaml |  DISTRO  | https://release-monitoring.org/project/004123 | 6.0.4        | 6.0.5        |     
                  python-pyzmq |  DISTRO  | https://release-monitoring.org/project/004104 | 25.1.2       | 27.3.0       |     
                 python-qrcode |  DISTRO  | https://release-monitoring.org/project/020011 | 8.2          | 8.3.1        |     
                  python-redis |  DISTRO  | https://release-monitoring.org/project/003992 | 8.2.0        | 8.2.1        |     
                  python-regex |  DISTRO  | https://release-monitoring.org/project/005548 | 2026.12.10   | 2026.12.31   |     
                python-rpds-py |  DISTRO  | https://release-monitoring.org/project/368622 | 2026.9.1     | 2026.12.2    |     
             python-s3transfer |  DISTRO  | https://release-monitoring.org/project/010428 | 0.19.3       | 0.19.5       |     
                   python-sbom |  GUESS   | https://release-monitoring.org/project/393347 | 0.5.0        | 0.7.1        |     
                  python-scipy |  DISTRO  | https://release-monitoring.org/project/004768 | 1.17.1       | 1.18.1       |     
                 python-semver |  DISTRO  | https://release-monitoring.org/project/012989 | 3.2.1        | 3.2.2        |     
             python-sentry-sdk |  DISTRO  | https://release-monitoring.org/project/021603 | 3.1.0        | 3.2.0b1      |     
            python-servestatic |  DISTRO  | https://release-monitoring.org/project/351059 | 4.5.1        | 4.5.2        |     
       python-simple-websocket |  DISTRO  | https://release-monitoring.org/project/192357 | 1.1.0        | 1.3.1        |     
                    python-sip |  DISTRO  | https://release-monitoring.org/project/013626 | 4.19.25      | 6.17.5       |     
            python-smbprotocol |  DISTRO  | https://release-monitoring.org/project/047981 | 1.17.0       | 1.18.0       |     
                 python-smmap2 |  DISTRO  | https://release-monitoring.org/project/012729 | 5.0.3        | 6.0.0        |     
               python-socketio |  DISTRO  | https://release-monitoring.org/project/021611 | 5.19.0       | 5.20.0       |     
              python-soupsieve |  DISTRO  | https://release-monitoring.org/project/027570 | 4.1.4        | 4.1.6        |     
              python-starlette |  DISTRO  | https://release-monitoring.org/project/036570 | 1.10.0       | 1.11.2       |     
                python-systemd |  DISTRO  | https://release-monitoring.org/project/007314 | 235          | 236          |     
                python-tempora |  DISTRO  | https://release-monitoring.org/project/021225 | 5.8.1        | 5.13.0       |     
              python-texttable |  DISTRO  | https://release-monitoring.org/project/011635 | 1.7.5        | 1.7.6        |     
           python-tortoise-orm |  DISTRO  | https://release-monitoring.org/project/033168 | 1.1.9        | 1.2.0        |     
                   python-tqdm |  DISTRO  | https://release-monitoring.org/project/036051 | 4.70.1       | 4.70.2       |     
                  python-txaio |  DISTRO  | https://release-monitoring.org/project/007202 | 26.11.1      | 26.12.1      |     
                  python-typer |  DISTRO  | https://release-monitoring.org/project/058739 | 0.28.0       | 0.30.1       |     
           python-types-psutil |  DISTRO  | https://release-monitoring.org/project/221807 | 7.2.2.202... | 7.2.2.202... |     
  python-types-python-dateutil |  DISTRO  | https://release-monitoring.org/project/147859 | 2.9.0.202... | 2.9.0.202... |     
                python-urllib3 |  DISTRO  | https://release-monitoring.org/project/004078 | 2.8.0        | 2.8.1        |     
                  python-urwid |  DISTRO  | https://release-monitoring.org/project/004079 | 5.2.1        | 5.4.0        |     
         python-urwid-readline |  DISTRO  | https://release-monitoring.org/project/084198 | 0.15.1       | 0.17.0       |     
               python-uv-build |  DISTRO  | https://release-monitoring.org/project/377550 | 0.13.14      | 0.14.0       |     
                python-uvicorn |  DISTRO  | https://release-monitoring.org/project/028526 | 0.56.0       | 0.58.0       |     
                 python-web2py |  DISTRO  | https://release-monitoring.org/project/020617 | v3.1.1       | 3.4.3        |     
             python-xlsxwriter |  DISTRO  | https://release-monitoring.org/project/012031 | 3.3.5        | 3.3.7        |     
                  python-zlmdb |  DISTRO  | https://release-monitoring.org/project/066674 | 23.1.1       | 26.12.1      |     
                          qemu |  DISTRO  | https://release-monitoring.org/project/013607 | 11.1.3       | 11.2.0       |     
                         qlibc |  DISTRO  | https://release-monitoring.org/project/021737 | 2.4.7        | 2.5.1        | ORPH
               qoriq-mc-binary |  DISTRO  | https://release-monitoring.org/project/377827 | 10.39.0      | 10.300.138   |     
                qoriq-mc-utils |  DISTRO  | https://release-monitoring.org/project/377824 | 10.39.0      | 10.41.0      |     
                          qpdf |  DISTRO  | https://release-monitoring.org/project/005542 | 12.4.3       | 12.4.4       |     
                   qpid-proton |  DISTRO  | https://release-monitoring.org/project/015198 | 0.40.0       | 0.41.1       |     
                       qt5coap |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                        qt5knx |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                       qt5mqtt |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                      qt5opcua |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                  qt5webengine |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.19      | 6.12.1       |     
                     quotatool |  DISTRO  | https://release-monitoring.org/project/004146 | 1.6.4        | 1.8.0        | ORPH
                    rabbitmq-c |  DISTRO  | https://release-monitoring.org/project/013768 | 0.14.0       | 0.18.2       |     
                         ragel |  DISTRO  | https://release-monitoring.org/project/012105 | 6.10         | 7.1.0        | ORPH
                     rasdaemon |  DISTRO  | https://release-monitoring.org/project/377958 | 0.8.4        | 1.0.1        |     
           raspberrypi-usbboot |  DISTRO  | https://release-monitoring.org/project/115700 | 20250227-... | 20261202-... | ORPH
                         redis |  DISTRO  | https://release-monitoring.org/project/004181 | 8.10.3       | 8.12.2       |     
                     refpolicy |  DISTRO  | https://release-monitoring.org/project/021663 | 2.20250923   | 2.20260922   |     
                        reproc |  DISTRO  | https://release-monitoring.org/project/151400 | 14.2.4       | 14.2.8       |     
                   restorecond |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       | ORPH
                         rhash |  DISTRO  | https://release-monitoring.org/project/013843 | 1.4.4        | 1.4.7        | ORPH
                       ripgrep |  DISTRO  | https://release-monitoring.org/project/015461 | 14.1.1       | 16.0.0       |     
                        rlwrap |  DISTRO  | https://release-monitoring.org/project/004199 | 0.46.1       | 0.48         |     
                       rocksdb |  DISTRO  | https://release-monitoring.org/project/015560 | 11.0.4       | 11.14.0      |     
                       rsyslog |  DISTRO  | https://release-monitoring.org/project/004218 | 8.2510.0     | 8.2612.1     |     
                      rt-tests |  DISTRO  | https://release-monitoring.org/project/059450 | 2.8          | 2.11         |     
                      rtorrent |  DISTRO  | https://release-monitoring.org/project/004221 | 0.15.3       | 0.16.32      | ORPH
                          rtty |  DISTRO  | https://release-monitoring.org/project/087994 | 9.2.1        | 9.3.0        |     
                          ruby |  DISTRO  | https://release-monitoring.org/project/004223 | 4.0.10       | 4.1.0        |     
                          runc |  DISTRO  | https://release-monitoring.org/project/007462 | 1.5.3        | 1.6.1        |     
                          rust |  DISTRO  | https://release-monitoring.org/project/007635 | 1.100.1      | 1.101.0      |     
                      rust-bin |  DISTRO  | https://release-monitoring.org/project/007635 | 1.100.1      | 1.101.0      |     
                         rygel |  DISTRO  | https://release-monitoring.org/project/004751 | 0.42.5       | 46.1         |     
                    s390-tools |  DISTRO  | https://release-monitoring.org/project/010714 | 2.44.0       | 2.44.1       |     
                            s6 |  DISTRO  | https://release-monitoring.org/project/005485 | 2.13.1.0     | 2.15.1.1     |     
                        s6-dns |  DISTRO  | https://release-monitoring.org/project/016547 | 2.4.0.0      | 2.4.1.3      |     
                 s6-linux-init |  DISTRO  | https://release-monitoring.org/project/016552 | 1.1.2.1      | 1.2.0.2      |     
                s6-linux-utils |  DISTRO  | https://release-monitoring.org/project/016551 | 2.6.2.1      | 2.6.4.1      |     
                 s6-networking |  DISTRO  | https://release-monitoring.org/project/016550 | 2.7.0.4      | 2.8.0.1      |     
             s6-portable-utils |  DISTRO  | https://release-monitoring.org/project/016549 | 2.3.0.4      | 2.3.1.2      |     
                         s6-rc |  DISTRO  | https://release-monitoring.org/project/016548 | 0.5.5.0      | 0.8.0.2      |     
                      safeclib |  DISTRO  | https://release-monitoring.org/project/021385 | 3.9.1        | 08032024     |     
                  sane-airscan |  DISTRO  | https://release-monitoring.org/project/121086 | 0.99.37      | 0.99.38      |     
                           sbc |  DISTRO  | https://release-monitoring.org/project/016338 | 2.1          | 2.2          |     
                        screen |  DISTRO  | https://release-monitoring.org/project/004772 | 5.0.3        | 5.0.4        | ORPH
                        scrypt |  DISTRO  | https://release-monitoring.org/project/021238 | 1.3.2        | 1.3.3        |     
                     sdbus-cpp |  DISTRO  | https://release-monitoring.org/project/070626 | 2.3.1        | 2.4.0        |     
                           sdl |  DISTRO  | https://release-monitoring.org/project/004777 | 1.2.15       | 3.4.22       | ORPH
                    sdl2_image |  DISTRO  | https://release-monitoring.org/project/004781 | 2.8.12       | 3.4.10       |     
                    sdl2_mixer |  DISTRO  | https://release-monitoring.org/project/004782 | 2.6.3        | 3.2.6        | ORPH
                      sdl2_net |  DISTRO  | https://release-monitoring.org/project/004783 | 2.2.0        | 3.2.0        | ORPH
                          sdl3 |  DISTRO  | https://release-monitoring.org/project/375746 | 3.4.20       | 3.4.22       |     
                    sdl3_image |  DISTRO  | https://release-monitoring.org/project/004781 | 3.4.6        | 3.4.10       |     
                       sdl_gfx |  DISTRO  | https://release-monitoring.org/project/004778 | 2.0.23       | 2.0.27       | ORPH
                     sdl_sound |  DISTRO  | https://release-monitoring.org/project/010262 | 1.0.3        | 2.0.6        | ORPH
                         seatd |  DISTRO  | https://release-monitoring.org/project/234932 | 0.9.1        | 0.9.3        | ORPH
                       sedutil |  DISTRO  | https://release-monitoring.org/project/015203 | 1.20.0       | 1.49.13      |     
                selinux-python |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       |     
                semodule-utils |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12.1       | ORPH
                 sentry-native |  DISTRO  | https://release-monitoring.org/project/135639 | 0.4.1        | 0.17.8       |     
                       ser2net |  DISTRO  | https://release-monitoring.org/project/021655 | 4.6.8        | 4.6.11       |     
                          serd |  DISTRO  | https://release-monitoring.org/project/230531 | 0.32.8       | 0.32.10      |     
                     sg3_utils |  DISTRO  | https://release-monitoring.org/project/004801 | 1.48         | 1.49         |     
                        shadow |  DISTRO  | https://release-monitoring.org/project/004802 | 4.18.0       | 4.21.1       |     
                shairport-sync |  DISTRO  | https://release-monitoring.org/project/021384 | 5.8.2        | 5.9          | ORPH
              shared-mime-info |  DISTRO  | https://release-monitoring.org/project/005524 | 1.12         | 2.5.1        | ORPH
                   shellinabox |  DISTRO  | https://release-monitoring.org/project/009501 | 2.20         | 2.21         |     
              signal-estimator |  DISTRO  | https://release-monitoring.org/project/284559 | v0.0.4       | 0.1.0        | ORPH
                       siproxd |  DISTRO  | https://release-monitoring.org/project/179540 | 0.8.3        | 0.8.4        |     
                       skalibs |  DISTRO  | https://release-monitoring.org/project/005486 | 2.14.3.0     | 2.16.0.0     |     
                         slirp |  DISTRO  | https://release-monitoring.org/project/096796 | 4.9.1        | 4.9.9        | ORPH
                   slirp4netns |  DISTRO  | https://release-monitoring.org/project/096795 | 1.3.3        | 1.3.8        |     
                        snappy |  DISTRO  | https://release-monitoring.org/project/004844 | 1.2.2        | 1.3.1        | ORPH
                        sngrep |  DISTRO  | https://release-monitoring.org/project/017075 | 1.8.2        | 1.10.1       | ORPH
                        snmppp |  DISTRO  | https://release-monitoring.org/project/021318 | 3.6.5        | 4.0.3        |     
                        snooze |  DISTRO  | https://release-monitoring.org/project/376662 | 0.5          | 0.6          |     
                        snort3 |  DISTRO  | https://release-monitoring.org/project/013263 | 3.12.2.0     | 3.13.3.0     |     
                     soapy-sdr |  DISTRO  | https://release-monitoring.org/project/014536 | 0.8.1        | 0.9.0        | ORPH
                       solarus |  DISTRO  | https://release-monitoring.org/project/021319 | 1.6.5        | 2.1.4        |     
       sound-theme-freedesktop |  DISTRO  | https://release-monitoring.org/project/010152 | 0.7          | 0.8          |     
                    spawn-fcgi |  DISTRO  | https://release-monitoring.org/project/005388 | 1.6.4        | 1.6.6        | ORPH
                         spice |  DISTRO  | https://release-monitoring.org/project/004871 | 0.15.2       | 0.16.0       | ORPH
                spice-protocol |  DISTRO  | https://release-monitoring.org/project/014892 | 0.14.4       | 0.14.5       | ORPH
                 spirv-headers |  DISTRO  | https://release-monitoring.org/project/230542 | 1.4.357.0    | 2026.08.0    | ORPH
         spirv-llvm-translator |  DISTRO  | https://release-monitoring.org/project/227273 | 23.1.1       | 23.1.4       | ORPH
                   spirv-tools |  DISTRO  | https://release-monitoring.org/project/334920 | 1.4.357.0    | 1.4.370.0    | ORPH
                     sqlcipher |  DISTRO  | https://release-monitoring.org/project/011213 | 4.5.5        | 4.22.0       |     
                         squid |  DISTRO  | https://release-monitoring.org/project/004880 | 7.7          | 7.8          | ORPH
                        sratom |  DISTRO  | https://release-monitoring.org/project/014903 | 0.6.14       | 0.6.22       |     
                         sshfs |  DISTRO  | https://release-monitoring.org/project/011058 | 3.7.6        | 3.7.7        | ORPH
                          sslh |  DISTRO  | https://release-monitoring.org/project/006184 | 2.0.1        | 2.3.2        | ORPH
             start-stop-daemon |  DISTRO  | https://release-monitoring.org/project/008127 | 1.20.7.1     | 1.23.12      | ORPH
                        stella |  DISTRO  | https://release-monitoring.org/project/006861 | 6.7.1        | 7.0c         |     
                        strace |  DISTRO  | https://release-monitoring.org/project/004897 | 7.3          | 7.4          |     
                     stress-ng |  DISTRO  | https://release-monitoring.org/project/012538 | 0.21.02      | 0.22.03      |     
                    strongswan |  DISTRO  | https://release-monitoring.org/project/004899 | 6.0.5        | 6.2.0        |     
                       stunnel |  DISTRO  | https://release-monitoring.org/project/004901 | 5.80         | 5.83         |     
                    subversion |  DISTRO  | https://release-monitoring.org/project/004905 | 1.14.5       | 1.15.0       |     
                   superiotool |  DISTRO  | https://release-monitoring.org/project/010128 | 24.05        | 26.12        |     
                      supertux |  DISTRO  | https://release-monitoring.org/project/004911 | 0.6.3        | 0.7.0.2      |     
                      suricata |  DISTRO  | https://release-monitoring.org/project/010925 | 8.0.7        | 8.0.9        |     
                        swaybg |  DISTRO  | https://release-monitoring.org/project/020562 | 1.2.1        | 1.2.2        |     
                         swipl |  DISTRO  | https://release-monitoring.org/project/236197 | 10.0.2       | 11.1.1       |     
                  swugenerator |  DISTRO  | https://release-monitoring.org/project/368611 | 0.9          | 0.10         |     
                       synergy |  DISTRO  | https://release-monitoring.org/project/005718 | 2.0.12-beta  | 2.3.2        |     
                        sysdig |  DISTRO  | https://release-monitoring.org/project/016898 | 0.29.3       | 0.41.4       |     
                       sysprof |  DISTRO  | https://release-monitoring.org/project/021649 | 49.0         | 51.0         |     
                       sysrepo |  DISTRO  | https://release-monitoring.org/project/034820 | 3.7.11       | 5.5.2        |     
                   sysrepo-cpp |  DISTRO  | https://release-monitoring.org/project/388239 | 6            | 11           |     
                       sysstat |  DISTRO  | https://release-monitoring.org/project/004931 | 12.7.5       | 12.8.1       | ORPH
                       systemd |  DISTRO  | https://release-monitoring.org/project/005440 | 262.2        | 263          |     
             systemd-bootchart |  DISTRO  | https://release-monitoring.org/project/011774 | 233          | 235          | ORPH
                      sysvinit |  DISTRO  | https://release-monitoring.org/project/021648 | 3.14         | 3.18         | ORPH
                     tailscale |  DISTRO  | https://release-monitoring.org/project/141585 | 1.106.4      | 1.106.7      |     
                           tbb |  DISTRO  | https://release-monitoring.org/project/008217 | 2021.12.0    | 2023.3.0     |     
                           tcl |  DISTRO  | https://release-monitoring.org/project/004941 | 9.0.3        | 9.1.0        | ORPH
                         tclap |  DISTRO  | https://release-monitoring.org/project/004942 | 1.2.4        | 1.6.0        | ORPH
                     tcpreplay |  DISTRO  | https://release-monitoring.org/project/013716 | 4.6.2        | 4.6.4        | ORPH
                      tealdeer |  DISTRO  | https://release-monitoring.org/project/084521 | 1.6.1        | 1.9.1        |     
               tensorflow-lite |  DISTRO  | https://release-monitoring.org/project/016141 | 2.11.0       | 2.22.1       |     
                   terminology |  DISTRO  | https://release-monitoring.org/project/004951 | 1.12.1       | 1.14.0       |     
                 tesseract-ocr |  DISTRO  | https://release-monitoring.org/project/004954 | 5.5.2        | 5.5.6        |     
                      thermald |  DISTRO  | https://release-monitoring.org/project/014500 | 2.5.13       | 2.15.10      |     
                           tig |  DISTRO  | https://release-monitoring.org/project/004969 | 2.6.0        | 2.6.1        |     
                          time |  DISTRO  | https://release-monitoring.org/project/004971 | 1.9          | 1.10         |     
                   timescaledb |  DISTRO  | https://release-monitoring.org/project/017545 | 2.32.1       | 2.32.3       |     
                      tinifier |  DISTRO  | https://release-monitoring.org/project/241900 | 4.1.0        | 5.1.3        |     
                      tinycbor |  DISTRO  | https://release-monitoring.org/project/021379 | 7.0          | 7.1          |     
                     tinyproxy |  DISTRO  | https://release-monitoring.org/project/008699 | 1.11.2       | 1.11.3       | ORPH
                       tinyssh |  DISTRO  | https://release-monitoring.org/project/014678 | 20240101     | 20261101     |     
                       tipidee |  DISTRO  | https://release-monitoring.org/project/373437 | 0.0.5.1      | 0.0.8.0      |     
                            tk |  DISTRO  | https://release-monitoring.org/project/011426 | 9.0.3        | 9.1.0        |     
                   tl-expected |  DISTRO  | https://release-monitoring.org/project/112689 | v1.0.0       | 1.3.1        |     
                     tpm-tools |  DISTRO  | https://release-monitoring.org/project/021640 | 1.3.9.1      | 1.3.9.2      |     
                    tpm2-abrmd |  DISTRO  | https://release-monitoring.org/project/016819 | 3.0.0        | 3.1.0        | ORPH
                          tree |  DISTRO  | https://release-monitoring.org/project/005006 | 2.2.1        | 2.3.2        |     
                   uboot-tools |  DISTRO  | https://release-monitoring.org/project/005022 | 2026.07      | 2026.10      | ORPH
                        uclibc |  DISTRO  | https://release-monitoring.org/project/013815 | 1.0.60       | 1.0.61       |     
                          uftp |  DISTRO  | https://release-monitoring.org/project/021638 | 5.0.3        | 5.0.5        | ORPH
                       uftrace |  DISTRO  | https://release-monitoring.org/project/195039 | 0.14         | 0.20         | ORPH
                           uhd |  DISTRO  | https://release-monitoring.org/project/012572 | 4.9.0.1      | 4.11.0.0     |     
                        umtprd |  DISTRO  | https://release-monitoring.org/project/046129 | 1.8.1        | 2.0.0        |     
                         unrar |  DISTRO  | https://release-monitoring.org/project/013306 | 7.2.7        | 7.3.3        |     
                      upmpdcli |  DISTRO  | https://release-monitoring.org/project/015848 | 1.9.7        | 1.10.2       | ORPH
                        upower |  DISTRO  | https://release-monitoring.org/project/005056 | 0.99.19      | 1.91.6       |     
                           upx |  DISTRO  | https://release-monitoring.org/project/013737 | 4.2.1        | 5.3.1        |     
                        uredir |  DISTRO  | https://release-monitoring.org/project/125329 | 3.3          | 3.4          |     
                      usbredir |  DISTRO  | https://release-monitoring.org/project/016012 | 0.14.0       | 0.15.0       | ORPH
                      usbutils |  DISTRO  | https://release-monitoring.org/project/005061 | 019          | 020          | ORPH
                     ustreamer |  DISTRO  | https://release-monitoring.org/project/314869 | 6.61         | 6.67         |     
                      utf8proc |  DISTRO  | https://release-monitoring.org/project/007455 | 2.10.0       | 2.12.0       | ORPH
                        utfcpp |  DISTRO  | https://release-monitoring.org/project/020545 | 4.2.1        | 5.0.1        |     
                  v4l2loopback |  DISTRO  | https://release-monitoring.org/project/010956 | 0.15.3       | 0.15.4       |     
                          vala |  DISTRO  | https://release-monitoring.org/project/005065 | 0.56.18      | 0.56.19      | ORPH
                      valgrind |  DISTRO  | https://release-monitoring.org/project/013639 | 3.27.1       | 3.28.1       | ORPH
                      valijson |  DISTRO  | https://release-monitoring.org/project/018452 | 1.0.2        | 1.1.6        | ORPH
                           vdr |  DISTRO  | https://release-monitoring.org/project/005069 | 2.6.5        | 2.8.4        | ORPH
         vdr-plugin-vnsiserver |  DISTRO  | https://release-monitoring.org/project/005080 | 1.8.0        | 1.8.4        | ORPH
                           vim |  DISTRO  | https://release-monitoring.org/project/005092 | 9.2.1563     | 9.2.1611     |     
                        vnstat |  DISTRO  | https://release-monitoring.org/project/007283 | 2.13         | 2.14         |     
                          volk |  DISTRO  | https://release-monitoring.org/project/147733 | 3.2.0        | 3.3.0        |     
                           vte |  DISTRO  | https://release-monitoring.org/project/010895 | 0.66.2       | 0.84.3       | ORPH
                vulkan-headers |  DISTRO  | https://release-monitoring.org/project/088835 | 1.4.317      | 1.4.372      | ORPH
                 vulkan-loader |  DISTRO  | https://release-monitoring.org/project/230557 | 1.4.317      | 1.4.372      | ORPH
                    vulkan-sdk |  DISTRO  | https://release-monitoring.org/project/370476 | 1.4.313.0    | 1.4.370.0    | ORPH
                  vulkan-tools |  DISTRO  | https://release-monitoring.org/project/242111 | 1.4.317      | 1.4.372      | ORPH
                       wavemon |  DISTRO  | https://release-monitoring.org/project/005120 | 0.9.5        | 0.9.7        | ORPH
                       wavpack |  DISTRO  | https://release-monitoring.org/project/005121 | 5.7.0        | 5.9.0        | ORPH
                       wayland |  DISTRO  | https://release-monitoring.org/project/010061 | 1.24.0       | 1.26.0       |     
                 wayland-utils |  DISTRO  | https://release-monitoring.org/project/129361 | 1.2.0        | 1.3.0        | ORPH
                     webkitgtk |  DISTRO  | https://release-monitoring.org/project/005355 | 2.52.4       | 2.54.6       |     
       webrtc-audio-processing |  DISTRO  | https://release-monitoring.org/project/015929 | 1.3          | 2.1          | ORPH
                        weston |  DISTRO  | https://release-monitoring.org/project/013745 | 16.0.0       | 16.0.2       |     
                         which |  DISTRO  | https://release-monitoring.org/project/005127 | 2.23         | 2.26         |     
                          wine |  DISTRO  | https://release-monitoring.org/project/005134 | 11.0         | 11.23        |     
                   wireplumber |  DISTRO  | https://release-monitoring.org/project/235056 | 0.5.14       | 0.5.21       | ORPH
                       wlroots |  DISTRO  | https://release-monitoring.org/project/018357 | 0.20.2       | 0.20.3       |     
                       wolftpm |  DISTRO  | https://release-monitoring.org/project/256219 | 3.10.0       | 4.2.0        |     
                    wpan-tools |  DISTRO  | https://release-monitoring.org/project/021835 | 0.9          | 0.10         | ORPH
                     wpewebkit |  DISTRO  | https://release-monitoring.org/project/017557 | 2.50.5       | 2.54.6       |     
                       wtfutil |  DISTRO  | https://release-monitoring.org/project/243189 | 0.47.1       | 0.51.1       | ORPH
                        x11vnc |  DISTRO  | https://release-monitoring.org/project/010182 | 0.9.16       | 0.9.17       | ORPH
                        xapian |  DISTRO  | https://release-monitoring.org/project/015919 | 1.4.30       | 2.2.1        |     
                   xapp_bitmap |  DISTRO  | https://release-monitoring.org/project/000191 | 1.1.1        | 1.1.2        | ORPH
                  xapp_editres |  DISTRO  | https://release-monitoring.org/project/017160 | 1.0.9        | 1.1.1        | ORPH
                  xapp_fstobdf |  DISTRO  | https://release-monitoring.org/project/017156 | 1.0.7        | 1.0.8        | ORPH
                  xapp_iceauth |  DISTRO  | https://release-monitoring.org/project/015048 | 1.0.10       | 1.0.11       | ORPH
                      xapp_ico |  DISTRO  | https://release-monitoring.org/project/021722 | 1.0.6        | 1.0.7        | ORPH
                  xapp_listres |  DISTRO  | https://release-monitoring.org/project/017161 | 1.0.6        | 1.0.7        | ORPH
                     xapp_luit |  DISTRO  | https://release-monitoring.org/project/015047 | 1.1.1        | 20260907     | ORPH
              xapp_mkfontscale |  DISTRO  | https://release-monitoring.org/project/015043 | 1.2.3        | 1.2.4        | ORPH
                xapp_setxkbmap |  DISTRO  | https://release-monitoring.org/project/012314 | 1.3.4        | 1.3.5        | ORPH
                    xapp_xbiff |  DISTRO  | https://release-monitoring.org/project/015034 | 1.0.5        | 1.0.6        | ORPH
                    xapp_xcalc |  DISTRO  | https://release-monitoring.org/project/005164 | 1.1.2        | 1.1.3        | ORPH
               xapp_xclipboard |  DISTRO  | https://release-monitoring.org/project/015033 | 1.1.5        | 1.1.6        | ORPH
                   xapp_xclock |  DISTRO  | https://release-monitoring.org/project/015032 | 1.1.1        | 1.2.1        | ORPH
                    xapp_xedit |  DISTRO  | https://release-monitoring.org/project/005180 | 1.2.4        | 1.2.5        | ORPH
                      xapp_xev |  DISTRO  | https://release-monitoring.org/project/015026 | 1.2.6        | 1.2.7        | ORPH
                      xapp_xfd |  DISTRO  | https://release-monitoring.org/project/015024 | 1.1.4        | 1.1.6        | ORPH
                 xapp_xfontsel |  DISTRO  | https://release-monitoring.org/project/015023 | 1.1.1        | 1.1.2        | ORPH
                 xapp_xkbprint |  DISTRO  | https://release-monitoring.org/project/017159 | 1.0.7        | 1.0.8        | ORPH
                 xapp_xkbutils |  DISTRO  | https://release-monitoring.org/project/015016 | 1.0.6        | 1.0.7        | ORPH
                    xapp_xkill |  DISTRO  | https://release-monitoring.org/project/014993 | 1.0.6        | 1.0.7        | ORPH
                    xapp_xload |  DISTRO  | https://release-monitoring.org/project/014992 | 1.2.0        | 1.2.2        | ORPH
                 xapp_xlsatoms |  DISTRO  | https://release-monitoring.org/project/014990 | 1.1.4        | 1.1.5        | ORPH
               xapp_xlsclients |  DISTRO  | https://release-monitoring.org/project/014989 | 1.1.5        | 1.1.6        | ORPH
                 xapp_xlsfonts |  DISTRO  | https://release-monitoring.org/project/014964 | 1.0.8        | 1.0.9        | ORPH
                     xapp_xmag |  DISTRO  | https://release-monitoring.org/project/014963 | 1.0.8        | 1.0.9        | ORPH
                  xapp_xmodmap |  DISTRO  | https://release-monitoring.org/project/014960 | 1.0.11       | 1.0.12       | ORPH
                      xapp_xpr |  DISTRO  | https://release-monitoring.org/project/014959 | 1.2.0        | 1.2.1        | ORPH
                   xapp_xrandr |  DISTRO  | https://release-monitoring.org/project/014957 | 1.5.3        | 1.5.4        | ORPH
                     xapp_xrdb |  DISTRO  | https://release-monitoring.org/project/014956 | 1.2.2        | 1.2.3        | ORPH
                 xapp_xrefresh |  DISTRO  | https://release-monitoring.org/project/014955 | 1.1.0        | 1.1.1        | ORPH
                     xapp_xset |  DISTRO  | https://release-monitoring.org/project/014954 | 1.2.5        | 1.2.6        | ORPH
                 xapp_xsetroot |  DISTRO  | https://release-monitoring.org/project/014953 | 1.1.3        | 1.1.4        | ORPH
                 xapp_xstdcmap |  DISTRO  | https://release-monitoring.org/project/017150 | 1.0.5        | 1.0.6        | ORPH
                   xapp_xvinfo |  DISTRO  | https://release-monitoring.org/project/014951 | 1.1.5        | 1.1.6        | ORPH
                      xapp_xwd |  DISTRO  | https://release-monitoring.org/project/014950 | 1.0.9        | 1.0.10       | ORPH
                 xapp_xwininfo |  DISTRO  | https://release-monitoring.org/project/014949 | 1.1.6        | 1.1.7        | ORPH
                     xapp_xwud |  DISTRO  | https://release-monitoring.org/project/014948 | 1.0.7        | 1.0.8        | ORPH
                xdata_xbitmaps |  DISTRO  | https://release-monitoring.org/project/013645 | 1.1.3        | 1.1.4        | ORPH
                       xdotool |  DISTRO  | https://release-monitoring.org/project/008648 | 3.20211022.1 | 4.20260303.1 | ORPH
  xdriver_xf86-input-synaptics |  DISTRO  | https://release-monitoring.org/project/005239 | 1.10.0       | 1.10.1       | ORPH
    xdriver_xf86-input-vmmouse |  DISTRO  | https://release-monitoring.org/project/005244 | 13.2.0       | 13.2.1       | ORPH
              xfont_font-alias |  DISTRO  | https://release-monitoring.org/project/015059 | 1.0.5        | 1.0.6        | ORPH
               xfont_font-util |  DISTRO  | https://release-monitoring.org/project/015055 | 1.4.1        | 1.4.2        | ORPH
                      xfsprogs |  DISTRO  | https://release-monitoring.org/project/005188 | 6.19.0       | 7.3.0        | ORPH
              xkeyboard-config |  DISTRO  | https://release-monitoring.org/project/005191 | 2.38         | 2.49         | ORPH
                         xl2tp |  DISTRO  | https://release-monitoring.org/project/005193 | 1.3.19       | 1.3.21       | ORPH
                   xlib_libX11 |  DISTRO  | https://release-monitoring.org/project/001764 | 1.8.12       | 1.8.14       | ORPH
            xlib_libXcomposite |  DISTRO  | https://release-monitoring.org/project/001769 | 0.4.6        | 0.4.7        | ORPH
               xlib_libXdamage |  DISTRO  | https://release-monitoring.org/project/001771 | 1.1.6        | 1.1.7        | ORPH
                  xlib_libXext |  DISTRO  | https://release-monitoring.org/project/001774 | 1.3.6        | 1.3.7        | ORPH
                xlib_libXfont2 |  DISTRO  | https://release-monitoring.org/project/017165 | 2.0.9        | 2.0.10       | ORPH
                    xlib_libXi |  DISTRO  | https://release-monitoring.org/project/001778 | 1.8.2        | 1.8.4        | ORPH
              xlib_libXinerama |  DISTRO  | https://release-monitoring.org/project/001779 | 1.1.5        | 1.1.6        | ORPH
                   xlib_libXmu |  DISTRO  | https://release-monitoring.org/project/001785 | 1.2.1        | 1.3.1        | ORPH
                   xlib_libXpm |  DISTRO  | https://release-monitoring.org/project/001787 | 3.5.19       | 3.5.20       | ORPH
                xlib_libXrandr |  DISTRO  | https://release-monitoring.org/project/001788 | 1.5.4        | 1.5.5        | ORPH
               xlib_libXrender |  DISTRO  | https://release-monitoring.org/project/001789 | 0.9.12       | 0.9.13       | ORPH
                  xlib_libXtst |  DISTRO  | https://release-monitoring.org/project/001794 | 1.2.5        | 1.2.6        | ORPH
                  xlib_libXvMC |  DISTRO  | https://release-monitoring.org/project/001796 | 1.0.14       | 1.0.15       | ORPH
              xlib_libXxf86dga |  DISTRO  | https://release-monitoring.org/project/001797 | 1.1.6        | 1.1.7        | ORPH
               xlib_libXxf86vm |  DISTRO  | https://release-monitoring.org/project/001799 | 1.1.6        | 1.1.7        | ORPH
               xlib_libfontenc |  DISTRO  | https://release-monitoring.org/project/001613 | 1.1.8        | 1.1.10       | ORPH
               xlib_libxkbfile |  DISTRO  | https://release-monitoring.org/project/001781 | 1.1.3        | 1.2.0        | ORPH
                         xmrig |  DISTRO  | https://release-monitoring.org/project/017499 | 6.26.0       | 6.27.0       |     
                     xorgproto |  DISTRO  | https://release-monitoring.org/project/017190 | 2025.1       | 2026.1       | ORPH
                  xscreensaver |  DISTRO  | https://release-monitoring.org/project/005269 | 6.14         | 6.17         |     
           xserver_xorg-server |  DISTRO  | https://release-monitoring.org/project/005250 | 21.1.24      | 26.1.0       | ORPH
                xtables-addons |  DISTRO  | https://release-monitoring.org/project/007736 | 3.24         | 3.31         | ORPH
                         xterm |  DISTRO  | https://release-monitoring.org/project/005272 | 412          | 415          |     
              xutil_makedepend |  DISTRO  | https://release-monitoring.org/project/013528 | 1.0.9        | 1.0.10       | ORPH
                      xwayland |  DISTRO  | https://release-monitoring.org/project/180949 | 24.1.13      | 26.1.0       |     
                           yad |  DISTRO  | https://release-monitoring.org/project/005280 | 14.2         | 15.0         |     
                            yq |  DISTRO  | https://release-monitoring.org/project/303696 | 4.49.2       | 4.55.1       |     
                            z3 |  DISTRO  | https://release-monitoring.org/project/007812 | 4.16.0       | 5.5.0        |     
                        zabbix |  DISTRO  | https://release-monitoring.org/project/005492 | 7.2.15       | 8.0.1        |     
                          zbar |  DISTRO  | https://release-monitoring.org/project/013689 | 0.23.93      | 0.23.95      |     
                        zchunk |  DISTRO  | https://release-monitoring.org/project/178035 | 1.3.2        | 1.5.5        |     
                           zic |  DISTRO  | https://release-monitoring.org/project/016905 | 2026b        | 2026c        |     
                  zisofs-tools |  DISTRO  | https://release-monitoring.org/project/010520 | 1.1.11       | 1.1.11-5     | ORPH
                        zoxide |  DISTRO  | https://release-monitoring.org/project/098400 | 0.9.8        | 0.11.0       |     
                           zsh |  DISTRO  | https://release-monitoring.org/project/005307 | 5.9          | 5.9.3        |     
                     zxing-cpp |  DISTRO  | https://release-monitoring.org/project/101246 | 2.3.0        | 3.2.2        |     
                       zziplib |  DISTRO  | https://release-monitoring.org/project/013802 | 0.13.80      | 0.13.81      |     

Packages having CVEs
====================

CVEs for the 'master' branch
----------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-151039  | https://security-tracker.debian.org/tracker/CVE-2026-151039 
                        ffmpeg | CVE-2026-151025  | https://security-tracker.debian.org/tracker/CVE-2026-151025 
                        ffmpeg | CVE-2026-151026  | https://security-tracker.debian.org/tracker/CVE-2026-151026 
                        ffmpeg | CVE-2026-151043  | https://security-tracker.debian.org/tracker/CVE-2026-151043 
                        ffmpeg | CVE-2026-151027  | https://security-tracker.debian.org/tracker/CVE-2026-151027 
                        ffmpeg | CVE-2026-151032  | https://security-tracker.debian.org/tracker/CVE-2026-151032 
                        ffmpeg | CVE-2026-151040  | https://security-tracker.debian.org/tracker/CVE-2026-151040 
                        ffmpeg | CVE-2026-151045  | https://security-tracker.debian.org/tracker/CVE-2026-151045 
                        ffmpeg | CVE-2026-151031  | https://security-tracker.debian.org/tracker/CVE-2026-151031 
                        ffmpeg | CVE-2026-151022  | https://security-tracker.debian.org/tracker/CVE-2026-151022 
                        ffmpeg | CVE-2026-151041  | https://security-tracker.debian.org/tracker/CVE-2026-151041 
                        ffmpeg | CVE-2026-151044  | https://security-tracker.debian.org/tracker/CVE-2026-151044 
                        ffmpeg | CVE-2026-151033  | https://security-tracker.debian.org/tracker/CVE-2026-151033 
                        ffmpeg | CVE-2026-151042  | https://security-tracker.debian.org/tracker/CVE-2026-151042 
                        ffmpeg | CVE-2026-151036  | https://security-tracker.debian.org/tracker/CVE-2026-151036 
                        ffmpeg | CVE-2026-151020  | https://security-tracker.debian.org/tracker/CVE-2026-151020 
                        ffmpeg | CVE-2026-151035  | https://security-tracker.debian.org/tracker/CVE-2026-151035 
                        ffmpeg | CVE-2026-151028  | https://security-tracker.debian.org/tracker/CVE-2026-151028 
                        ffmpeg | CVE-2026-151030  | https://security-tracker.debian.org/tracker/CVE-2026-151030 
                        ffmpeg | CVE-2026-151029  | https://security-tracker.debian.org/tracker/CVE-2026-151029 
                        ffmpeg | CVE-2026-151021  | https://security-tracker.debian.org/tracker/CVE-2026-151021 
                        ffmpeg | CVE-2026-151024  | https://security-tracker.debian.org/tracker/CVE-2026-151024 
                        ffmpeg | CVE-2026-151018  | https://security-tracker.debian.org/tracker/CVE-2026-151018 
                        ffmpeg | CVE-2026-151019  | https://security-tracker.debian.org/tracker/CVE-2026-151019 
                        ffmpeg | CVE-2026-151034  | https://security-tracker.debian.org/tracker/CVE-2026-151034 
                        ffmpeg | CVE-2026-151038  | https://security-tracker.debian.org/tracker/CVE-2026-151038 
                        ffmpeg | CVE-2026-151023  | https://security-tracker.debian.org/tracker/CVE-2026-151023 
                        ffmpeg | CVE-2026-151037  | https://security-tracker.debian.org/tracker/CVE-2026-151037 
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-137057  | https://security-tracker.debian.org/tracker/CVE-2026-137057 
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2026.11.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-151039  | https://security-tracker.debian.org/tracker/CVE-2026-151039 
                        ffmpeg | CVE-2026-151025  | https://security-tracker.debian.org/tracker/CVE-2026-151025 
                        ffmpeg | CVE-2026-151026  | https://security-tracker.debian.org/tracker/CVE-2026-151026 
                        ffmpeg | CVE-2026-151043  | https://security-tracker.debian.org/tracker/CVE-2026-151043 
                        ffmpeg | CVE-2026-151027  | https://security-tracker.debian.org/tracker/CVE-2026-151027 
                        ffmpeg | CVE-2026-151032  | https://security-tracker.debian.org/tracker/CVE-2026-151032 
                        ffmpeg | CVE-2026-151040  | https://security-tracker.debian.org/tracker/CVE-2026-151040 
                        ffmpeg | CVE-2026-151045  | https://security-tracker.debian.org/tracker/CVE-2026-151045 
                        ffmpeg | CVE-2026-151031  | https://security-tracker.debian.org/tracker/CVE-2026-151031 
                        ffmpeg | CVE-2026-151022  | https://security-tracker.debian.org/tracker/CVE-2026-151022 
                        ffmpeg | CVE-2026-151041  | https://security-tracker.debian.org/tracker/CVE-2026-151041 
                        ffmpeg | CVE-2026-151044  | https://security-tracker.debian.org/tracker/CVE-2026-151044 
                        ffmpeg | CVE-2026-151033  | https://security-tracker.debian.org/tracker/CVE-2026-151033 
                        ffmpeg | CVE-2026-151042  | https://security-tracker.debian.org/tracker/CVE-2026-151042 
                        ffmpeg | CVE-2026-151036  | https://security-tracker.debian.org/tracker/CVE-2026-151036 
                        ffmpeg | CVE-2026-151020  | https://security-tracker.debian.org/tracker/CVE-2026-151020 
                        ffmpeg | CVE-2026-151035  | https://security-tracker.debian.org/tracker/CVE-2026-151035 
                        ffmpeg | CVE-2026-151028  | https://security-tracker.debian.org/tracker/CVE-2026-151028 
                        ffmpeg | CVE-2026-151030  | https://security-tracker.debian.org/tracker/CVE-2026-151030 
                        ffmpeg | CVE-2026-151029  | https://security-tracker.debian.org/tracker/CVE-2026-151029 
                        ffmpeg | CVE-2026-151021  | https://security-tracker.debian.org/tracker/CVE-2026-151021 
                        ffmpeg | CVE-2026-151024  | https://security-tracker.debian.org/tracker/CVE-2026-151024 
                        ffmpeg | CVE-2026-151018  | https://security-tracker.debian.org/tracker/CVE-2026-151018 
                        ffmpeg | CVE-2026-151019  | https://security-tracker.debian.org/tracker/CVE-2026-151019 
                        ffmpeg | CVE-2026-151034  | https://security-tracker.debian.org/tracker/CVE-2026-151034 
                        ffmpeg | CVE-2026-151038  | https://security-tracker.debian.org/tracker/CVE-2026-151038 
                        ffmpeg | CVE-2026-151023  | https://security-tracker.debian.org/tracker/CVE-2026-151023 
                        ffmpeg | CVE-2026-151037  | https://security-tracker.debian.org/tracker/CVE-2026-151037 
                        ffmpeg | CVE-2026-137908  | https://security-tracker.debian.org/tracker/CVE-2026-137908 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135708  | https://security-tracker.debian.org/tracker/CVE-2026-135708 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135739  | https://security-tracker.debian.org/tracker/CVE-2026-135739 
                        ffmpeg | CVE-2026-135717  | https://security-tracker.debian.org/tracker/CVE-2026-135717 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135718  | https://security-tracker.debian.org/tracker/CVE-2026-135718 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-137057  | https://security-tracker.debian.org/tracker/CVE-2026-137057 
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                       unbound | CVE-2026-131913  | https://security-tracker.debian.org/tracker/CVE-2026-131913 
                       unbound | CVE-2026-109125  | https://security-tracker.debian.org/tracker/CVE-2026-109125 
                       unbound | CVE-2026-35501   | https://security-tracker.debian.org/tracker/CVE-2026-35501  
                       unbound | CVE-2026-134909  | https://security-tracker.debian.org/tracker/CVE-2026-134909 
                       unbound | CVE-2026-134912  | https://security-tracker.debian.org/tracker/CVE-2026-134912 
                       unbound | CVE-2026-134918  | https://security-tracker.debian.org/tracker/CVE-2026-134918 
                       unbound | CVE-2026-97206   | https://security-tracker.debian.org/tracker/CVE-2026-97206  
                       unbound | CVE-2026-133572  | https://security-tracker.debian.org/tracker/CVE-2026-133572 
                       unbound | CVE-2026-133569  | https://security-tracker.debian.org/tracker/CVE-2026-133569 
                       unbound | CVE-2026-133557  | https://security-tracker.debian.org/tracker/CVE-2026-133557 
                       unbound | CVE-2026-96405   | https://security-tracker.debian.org/tracker/CVE-2026-96405  
                       unbound | CVE-2026-50106   | https://security-tracker.debian.org/tracker/CVE-2026-50106  
                       unbound | CVE-2026-129515  | https://security-tracker.debian.org/tracker/CVE-2026-129515 
                       unbound | CVE-2026-137154  | https://security-tracker.debian.org/tracker/CVE-2026-137154 
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                    util-linux | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2026.08.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
                      binutils | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
                      binutils | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
                      binutils | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
                      binutils | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
                      binutils | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
                      binutils | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
                      binutils | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
                      binutils | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                     coreutils | CVE-2026-56391   | https://security-tracker.debian.org/tracker/CVE-2026-56391  
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        dhcpcd | CVE-2026-56113   | https://security-tracker.debian.org/tracker/CVE-2026-56113  
                        dhcpcd | CVE-2026-56114   | https://security-tracker.debian.org/tracker/CVE-2026-56114  
                        dhcpcd | CVE-2026-56116   | https://security-tracker.debian.org/tracker/CVE-2026-56116  
                        dhcpcd | CVE-2026-56117   | https://security-tracker.debian.org/tracker/CVE-2026-56117  
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                 docker-engine | CVE-2026-41568   | https://security-tracker.debian.org/tracker/CVE-2026-41568  
                 docker-engine | CVE-2026-42306   | https://security-tracker.debian.org/tracker/CVE-2026-42306  
                      domoticz | CVE-2026-1001    | https://security-tracker.debian.org/tracker/CVE-2026-1001   
                       dovecot | CVE-2025-59032   | https://security-tracker.debian.org/tracker/CVE-2025-59032  
                       dovecot | CVE-2025-59028   | https://security-tracker.debian.org/tracker/CVE-2025-59028  
                       dovecot | CVE-2025-59031   | https://security-tracker.debian.org/tracker/CVE-2025-59031  
                       dovecot | CVE-2026-33603   | https://security-tracker.debian.org/tracker/CVE-2026-33603  
                       dovecot | CVE-2026-0394    | https://security-tracker.debian.org/tracker/CVE-2026-0394   
                       dovecot | CVE-2026-40016   | https://security-tracker.debian.org/tracker/CVE-2026-40016  
                       dovecot | CVE-2026-40020   | https://security-tracker.debian.org/tracker/CVE-2026-40020  
                       dovecot | CVE-2026-42006   | https://security-tracker.debian.org/tracker/CVE-2026-42006  
                       dovecot | CVE-2026-24031   | https://security-tracker.debian.org/tracker/CVE-2026-24031  
                       dovecot | CVE-2026-27857   | https://security-tracker.debian.org/tracker/CVE-2026-27857  
                       dovecot | CVE-2026-27855   | https://security-tracker.debian.org/tracker/CVE-2026-27855  
                       dovecot | CVE-2026-27858   | https://security-tracker.debian.org/tracker/CVE-2026-27858  
                       dovecot | CVE-2026-27856   | https://security-tracker.debian.org/tracker/CVE-2026-27856  
                       dovecot | CVE-2026-27860   | https://security-tracker.debian.org/tracker/CVE-2026-27860  
                       dovecot | CVE-2026-27851   | https://security-tracker.debian.org/tracker/CVE-2026-27851  
                       dovecot | CVE-2026-27859   | https://security-tracker.debian.org/tracker/CVE-2026-27859  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2023-50007   | https://security-tracker.debian.org/tracker/CVE-2023-50007  
                        ffmpeg | CVE-2023-50008   | https://security-tracker.debian.org/tracker/CVE-2023-50008  
                        ffmpeg | CVE-2023-50009   | https://security-tracker.debian.org/tracker/CVE-2023-50009  
                        ffmpeg | CVE-2023-50010   | https://security-tracker.debian.org/tracker/CVE-2023-50010  
                        ffmpeg | CVE-2023-49502   | https://security-tracker.debian.org/tracker/CVE-2023-49502  
                        ffmpeg | CVE-2024-31585   | https://security-tracker.debian.org/tracker/CVE-2024-31585  
                        ffmpeg | CVE-2024-31582   | https://security-tracker.debian.org/tracker/CVE-2024-31582  
                        ffmpeg | CVE-2024-31578   | https://security-tracker.debian.org/tracker/CVE-2024-31578  
                        ffmpeg | CVE-2025-12343   | https://security-tracker.debian.org/tracker/CVE-2025-12343  
                        ffmpeg | CVE-2025-1373    | https://security-tracker.debian.org/tracker/CVE-2025-1373   
                        ffmpeg | CVE-2025-10256   | https://security-tracker.debian.org/tracker/CVE-2025-10256  
                        ffmpeg | CVE-2025-1594    | https://security-tracker.debian.org/tracker/CVE-2025-1594   
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-151039  | https://security-tracker.debian.org/tracker/CVE-2026-151039 
                        ffmpeg | CVE-2026-151025  | https://security-tracker.debian.org/tracker/CVE-2026-151025 
                        ffmpeg | CVE-2026-151026  | https://security-tracker.debian.org/tracker/CVE-2026-151026 
                        ffmpeg | CVE-2026-151043  | https://security-tracker.debian.org/tracker/CVE-2026-151043 
                        ffmpeg | CVE-2026-151032  | https://security-tracker.debian.org/tracker/CVE-2026-151032 
                        ffmpeg | CVE-2026-151040  | https://security-tracker.debian.org/tracker/CVE-2026-151040 
                        ffmpeg | CVE-2026-151045  | https://security-tracker.debian.org/tracker/CVE-2026-151045 
                        ffmpeg | CVE-2026-151031  | https://security-tracker.debian.org/tracker/CVE-2026-151031 
                        ffmpeg | CVE-2026-151022  | https://security-tracker.debian.org/tracker/CVE-2026-151022 
                        ffmpeg | CVE-2026-151041  | https://security-tracker.debian.org/tracker/CVE-2026-151041 
                        ffmpeg | CVE-2026-151044  | https://security-tracker.debian.org/tracker/CVE-2026-151044 
                        ffmpeg | CVE-2026-151033  | https://security-tracker.debian.org/tracker/CVE-2026-151033 
                        ffmpeg | CVE-2026-151042  | https://security-tracker.debian.org/tracker/CVE-2026-151042 
                        ffmpeg | CVE-2026-151036  | https://security-tracker.debian.org/tracker/CVE-2026-151036 
                        ffmpeg | CVE-2026-151020  | https://security-tracker.debian.org/tracker/CVE-2026-151020 
                        ffmpeg | CVE-2026-151035  | https://security-tracker.debian.org/tracker/CVE-2026-151035 
                        ffmpeg | CVE-2026-151028  | https://security-tracker.debian.org/tracker/CVE-2026-151028 
                        ffmpeg | CVE-2026-151029  | https://security-tracker.debian.org/tracker/CVE-2026-151029 
                        ffmpeg | CVE-2026-151021  | https://security-tracker.debian.org/tracker/CVE-2026-151021 
                        ffmpeg | CVE-2026-151024  | https://security-tracker.debian.org/tracker/CVE-2026-151024 
                        ffmpeg | CVE-2026-151018  | https://security-tracker.debian.org/tracker/CVE-2026-151018 
                        ffmpeg | CVE-2026-151019  | https://security-tracker.debian.org/tracker/CVE-2026-151019 
                        ffmpeg | CVE-2026-151034  | https://security-tracker.debian.org/tracker/CVE-2026-151034 
                        ffmpeg | CVE-2026-151038  | https://security-tracker.debian.org/tracker/CVE-2026-151038 
                        ffmpeg | CVE-2026-151023  | https://security-tracker.debian.org/tracker/CVE-2026-151023 
                        ffmpeg | CVE-2026-151037  | https://security-tracker.debian.org/tracker/CVE-2026-151037 
                        ffmpeg | CVE-2026-64834   | https://security-tracker.debian.org/tracker/CVE-2026-64834  
                        ffmpeg | CVE-2026-64835   | https://security-tracker.debian.org/tracker/CVE-2026-64835  
                        ffmpeg | CVE-2026-64832   | https://security-tracker.debian.org/tracker/CVE-2026-64832  
                        ffmpeg | CVE-2026-64833   | https://security-tracker.debian.org/tracker/CVE-2026-64833  
                        ffmpeg | CVE-2026-64830   | https://security-tracker.debian.org/tracker/CVE-2026-64830  
                        ffmpeg | CVE-2026-30754   | https://security-tracker.debian.org/tracker/CVE-2026-30754  
                        ffmpeg | CVE-2026-96611   | https://security-tracker.debian.org/tracker/CVE-2026-96611  
                        ffmpeg | CVE-2026-137907  | https://security-tracker.debian.org/tracker/CVE-2026-137907 
                        ffmpeg | CVE-2026-137906  | https://security-tracker.debian.org/tracker/CVE-2026-137906 
                        ffmpeg | CVE-2026-137905  | https://security-tracker.debian.org/tracker/CVE-2026-137905 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-65706   | https://security-tracker.debian.org/tracker/CVE-2026-65706  
                        ffmpeg | CVE-2026-65704   | https://security-tracker.debian.org/tracker/CVE-2026-65704  
                        ffmpeg | CVE-2026-65703   | https://security-tracker.debian.org/tracker/CVE-2026-65703  
                        ffmpeg | CVE-2026-65705   | https://security-tracker.debian.org/tracker/CVE-2026-65705  
                        ffmpeg | CVE-2026-52297   | https://security-tracker.debian.org/tracker/CVE-2026-52297  
                        ffmpeg | CVE-2026-52296   | https://security-tracker.debian.org/tracker/CVE-2026-52296  
                        ffmpeg | CVE-2026-52295   | https://security-tracker.debian.org/tracker/CVE-2026-52295  
                        ffmpeg | CVE-2026-66037   | https://security-tracker.debian.org/tracker/CVE-2026-66037  
                        ffmpeg | CVE-2026-66039   | https://security-tracker.debian.org/tracker/CVE-2026-66039  
                        ffmpeg | CVE-2026-66040   | https://security-tracker.debian.org/tracker/CVE-2026-66040  
                        ffmpeg | CVE-2026-66036   | https://security-tracker.debian.org/tracker/CVE-2026-66036  
                        ffmpeg | CVE-2026-66038   | https://security-tracker.debian.org/tracker/CVE-2026-66038  
                        ffmpeg | CVE-2026-40962   | https://security-tracker.debian.org/tracker/CVE-2026-40962  
                        ffmpeg | CVE-2026-125203  | https://security-tracker.debian.org/tracker/CVE-2026-125203 
                        ffmpeg | CVE-2026-125226  | https://security-tracker.debian.org/tracker/CVE-2026-125226 
                        ffmpeg | CVE-2026-125227  | https://security-tracker.debian.org/tracker/CVE-2026-125227 
                        ffmpeg | CVE-2026-125201  | https://security-tracker.debian.org/tracker/CVE-2026-125201 
                        ffmpeg | CVE-2026-125257  | https://security-tracker.debian.org/tracker/CVE-2026-125257 
                        ffmpeg | CVE-2026-125206  | https://security-tracker.debian.org/tracker/CVE-2026-125206 
                        ffmpeg | CVE-2026-125216  | https://security-tracker.debian.org/tracker/CVE-2026-125216 
                        ffmpeg | CVE-2026-125261  | https://security-tracker.debian.org/tracker/CVE-2026-125261 
                        ffmpeg | CVE-2026-125209  | https://security-tracker.debian.org/tracker/CVE-2026-125209 
                        ffmpeg | CVE-2026-125250  | https://security-tracker.debian.org/tracker/CVE-2026-125250 
                        ffmpeg | CVE-2026-125242  | https://security-tracker.debian.org/tracker/CVE-2026-125242 
                        ffmpeg | CVE-2026-125204  | https://security-tracker.debian.org/tracker/CVE-2026-125204 
                        ffmpeg | CVE-2026-125245  | https://security-tracker.debian.org/tracker/CVE-2026-125245 
                        ffmpeg | CVE-2026-125231  | https://security-tracker.debian.org/tracker/CVE-2026-125231 
                        ffmpeg | CVE-2026-125264  | https://security-tracker.debian.org/tracker/CVE-2026-125264 
                        ffmpeg | CVE-2026-125266  | https://security-tracker.debian.org/tracker/CVE-2026-125266 
                        ffmpeg | CVE-2026-125267  | https://security-tracker.debian.org/tracker/CVE-2026-125267 
                        ffmpeg | CVE-2026-125224  | https://security-tracker.debian.org/tracker/CVE-2026-125224 
                        ffmpeg | CVE-2026-125260  | https://security-tracker.debian.org/tracker/CVE-2026-125260 
                        ffmpeg | CVE-2026-125259  | https://security-tracker.debian.org/tracker/CVE-2026-125259 
                        ffmpeg | CVE-2026-125221  | https://security-tracker.debian.org/tracker/CVE-2026-125221 
                        ffmpeg | CVE-2026-125210  | https://security-tracker.debian.org/tracker/CVE-2026-125210 
                        ffmpeg | CVE-2026-125240  | https://security-tracker.debian.org/tracker/CVE-2026-125240 
                        ffmpeg | CVE-2026-125214  | https://security-tracker.debian.org/tracker/CVE-2026-125214 
                        ffmpeg | CVE-2026-125255  | https://security-tracker.debian.org/tracker/CVE-2026-125255 
                        ffmpeg | CVE-2026-125235  | https://security-tracker.debian.org/tracker/CVE-2026-125235 
                        ffmpeg | CVE-2026-125205  | https://security-tracker.debian.org/tracker/CVE-2026-125205 
                        ffmpeg | CVE-2026-125244  | https://security-tracker.debian.org/tracker/CVE-2026-125244 
                        ffmpeg | CVE-2026-125238  | https://security-tracker.debian.org/tracker/CVE-2026-125238 
                        ffmpeg | CVE-2026-125239  | https://security-tracker.debian.org/tracker/CVE-2026-125239 
                        ffmpeg | CVE-2026-125241  | https://security-tracker.debian.org/tracker/CVE-2026-125241 
                        ffmpeg | CVE-2026-125217  | https://security-tracker.debian.org/tracker/CVE-2026-125217 
                        ffmpeg | CVE-2026-125202  | https://security-tracker.debian.org/tracker/CVE-2026-125202 
                        ffmpeg | CVE-2026-125268  | https://security-tracker.debian.org/tracker/CVE-2026-125268 
                        ffmpeg | CVE-2026-125208  | https://security-tracker.debian.org/tracker/CVE-2026-125208 
                        ffmpeg | CVE-2026-125254  | https://security-tracker.debian.org/tracker/CVE-2026-125254 
                        ffmpeg | CVE-2026-125222  | https://security-tracker.debian.org/tracker/CVE-2026-125222 
                        ffmpeg | CVE-2026-125213  | https://security-tracker.debian.org/tracker/CVE-2026-125213 
                        ffmpeg | CVE-2026-125246  | https://security-tracker.debian.org/tracker/CVE-2026-125246 
                        ffmpeg | CVE-2026-125211  | https://security-tracker.debian.org/tracker/CVE-2026-125211 
                        ffmpeg | CVE-2026-125243  | https://security-tracker.debian.org/tracker/CVE-2026-125243 
                        ffmpeg | CVE-2026-125225  | https://security-tracker.debian.org/tracker/CVE-2026-125225 
                        ffmpeg | CVE-2026-125232  | https://security-tracker.debian.org/tracker/CVE-2026-125232 
                        ffmpeg | CVE-2026-125230  | https://security-tracker.debian.org/tracker/CVE-2026-125230 
                        ffmpeg | CVE-2026-125219  | https://security-tracker.debian.org/tracker/CVE-2026-125219 
                        ffmpeg | CVE-2026-125251  | https://security-tracker.debian.org/tracker/CVE-2026-125251 
                        ffmpeg | CVE-2026-125256  | https://security-tracker.debian.org/tracker/CVE-2026-125256 
                        ffmpeg | CVE-2026-125258  | https://security-tracker.debian.org/tracker/CVE-2026-125258 
                        ffmpeg | CVE-2026-125252  | https://security-tracker.debian.org/tracker/CVE-2026-125252 
                        ffmpeg | CVE-2026-125270  | https://security-tracker.debian.org/tracker/CVE-2026-125270 
                        ffmpeg | CVE-2026-125262  | https://security-tracker.debian.org/tracker/CVE-2026-125262 
                        ffmpeg | CVE-2026-125269  | https://security-tracker.debian.org/tracker/CVE-2026-125269 
                        ffmpeg | CVE-2026-125207  | https://security-tracker.debian.org/tracker/CVE-2026-125207 
                        ffmpeg | CVE-2026-125228  | https://security-tracker.debian.org/tracker/CVE-2026-125228 
                        ffmpeg | CVE-2026-125247  | https://security-tracker.debian.org/tracker/CVE-2026-125247 
                        ffmpeg | CVE-2026-125212  | https://security-tracker.debian.org/tracker/CVE-2026-125212 
                        ffmpeg | CVE-2026-125218  | https://security-tracker.debian.org/tracker/CVE-2026-125218 
                        ffmpeg | CVE-2026-125200  | https://security-tracker.debian.org/tracker/CVE-2026-125200 
                        ffmpeg | CVE-2026-125220  | https://security-tracker.debian.org/tracker/CVE-2026-125220 
                        ffmpeg | CVE-2026-125265  | https://security-tracker.debian.org/tracker/CVE-2026-125265 
                        ffmpeg | CVE-2026-125229  | https://security-tracker.debian.org/tracker/CVE-2026-125229 
                        ffmpeg | CVE-2026-125236  | https://security-tracker.debian.org/tracker/CVE-2026-125236 
                        ffmpeg | CVE-2026-125233  | https://security-tracker.debian.org/tracker/CVE-2026-125233 
                        ffmpeg | CVE-2026-125253  | https://security-tracker.debian.org/tracker/CVE-2026-125253 
                        ffmpeg | CVE-2026-125234  | https://security-tracker.debian.org/tracker/CVE-2026-125234 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                        ffmpeg | CVE-2026-107696  | https://security-tracker.debian.org/tracker/CVE-2026-107696 
                        ffmpeg | CVE-2026-107675  | https://security-tracker.debian.org/tracker/CVE-2026-107675 
                        ffmpeg | CVE-2026-107698  | https://security-tracker.debian.org/tracker/CVE-2026-107698 
                        ffmpeg | CVE-2026-107676  | https://security-tracker.debian.org/tracker/CVE-2026-107676 
                        ffmpeg | CVE-2026-107695  | https://security-tracker.debian.org/tracker/CVE-2026-107695 
                        ffmpeg | CVE-2026-107678  | https://security-tracker.debian.org/tracker/CVE-2026-107678 
                        ffmpeg | CVE-2026-107677  | https://security-tracker.debian.org/tracker/CVE-2026-107677 
                        ffmpeg | CVE-2026-107660  | https://security-tracker.debian.org/tracker/CVE-2026-107660 
                        ffmpeg | CVE-2026-107697  | https://security-tracker.debian.org/tracker/CVE-2026-107697 
                        ffmpeg | CVE-2026-70631   | https://security-tracker.debian.org/tracker/CVE-2026-70631  
                        ffmpeg | CVE-2026-70628   | https://security-tracker.debian.org/tracker/CVE-2026-70628  
                        ffmpeg | CVE-2026-70630   | https://security-tracker.debian.org/tracker/CVE-2026-70630  
                        ffmpeg | CVE-2026-70629   | https://security-tracker.debian.org/tracker/CVE-2026-70629  
                        ffmpeg | CVE-2026-70632   | https://security-tracker.debian.org/tracker/CVE-2026-70632  
                        ffmpeg | CVE-2026-125070  | https://security-tracker.debian.org/tracker/CVE-2026-125070 
                        ffmpeg | CVE-2026-125064  | https://security-tracker.debian.org/tracker/CVE-2026-125064 
                        ffmpeg | CVE-2026-125073  | https://security-tracker.debian.org/tracker/CVE-2026-125073 
                        ffmpeg | CVE-2026-125068  | https://security-tracker.debian.org/tracker/CVE-2026-125068 
                        ffmpeg | CVE-2026-125069  | https://security-tracker.debian.org/tracker/CVE-2026-125069 
                        ffmpeg | CVE-2026-125067  | https://security-tracker.debian.org/tracker/CVE-2026-125067 
                        ffmpeg | CVE-2026-125097  | https://security-tracker.debian.org/tracker/CVE-2026-125097 
                        ffmpeg | CVE-2026-125065  | https://security-tracker.debian.org/tracker/CVE-2026-125065 
                        ffmpeg | CVE-2026-125099  | https://security-tracker.debian.org/tracker/CVE-2026-125099 
                        ffmpeg | CVE-2026-125071  | https://security-tracker.debian.org/tracker/CVE-2026-125071 
                        ffmpeg | CVE-2026-125096  | https://security-tracker.debian.org/tracker/CVE-2026-125096 
                        ffmpeg | CVE-2026-125066  | https://security-tracker.debian.org/tracker/CVE-2026-125066 
                        ffmpeg | CVE-2026-125098  | https://security-tracker.debian.org/tracker/CVE-2026-125098 
                        ffmpeg | CVE-2026-125095  | https://security-tracker.debian.org/tracker/CVE-2026-125095 
                        ffmpeg | CVE-2026-125072  | https://security-tracker.debian.org/tracker/CVE-2026-125072 
                        ffmpeg | CVE-2026-125102  | https://security-tracker.debian.org/tracker/CVE-2026-125102 
                        ffmpeg | CVE-2026-125178  | https://security-tracker.debian.org/tracker/CVE-2026-125178 
                        ffmpeg | CVE-2026-125185  | https://security-tracker.debian.org/tracker/CVE-2026-125185 
                        ffmpeg | CVE-2026-125177  | https://security-tracker.debian.org/tracker/CVE-2026-125177 
                        ffmpeg | CVE-2026-125186  | https://security-tracker.debian.org/tracker/CVE-2026-125186 
                        ffmpeg | CVE-2026-125179  | https://security-tracker.debian.org/tracker/CVE-2026-125179 
                        ffmpeg | CVE-2026-125194  | https://security-tracker.debian.org/tracker/CVE-2026-125194 
                        ffmpeg | CVE-2026-125188  | https://security-tracker.debian.org/tracker/CVE-2026-125188 
                        ffmpeg | CVE-2026-125171  | https://security-tracker.debian.org/tracker/CVE-2026-125171 
                        ffmpeg | CVE-2026-125182  | https://security-tracker.debian.org/tracker/CVE-2026-125182 
                        ffmpeg | CVE-2026-125183  | https://security-tracker.debian.org/tracker/CVE-2026-125183 
                        ffmpeg | CVE-2026-125197  | https://security-tracker.debian.org/tracker/CVE-2026-125197 
                        ffmpeg | CVE-2026-125103  | https://security-tracker.debian.org/tracker/CVE-2026-125103 
                        ffmpeg | CVE-2026-125101  | https://security-tracker.debian.org/tracker/CVE-2026-125101 
                        ffmpeg | CVE-2026-125187  | https://security-tracker.debian.org/tracker/CVE-2026-125187 
                        ffmpeg | CVE-2026-125193  | https://security-tracker.debian.org/tracker/CVE-2026-125193 
                        ffmpeg | CVE-2026-125198  | https://security-tracker.debian.org/tracker/CVE-2026-125198 
                        ffmpeg | CVE-2026-125184  | https://security-tracker.debian.org/tracker/CVE-2026-125184 
                        ffmpeg | CVE-2026-125100  | https://security-tracker.debian.org/tracker/CVE-2026-125100 
                        ffmpeg | CVE-2026-125195  | https://security-tracker.debian.org/tracker/CVE-2026-125195 
                        ffmpeg | CVE-2026-125192  | https://security-tracker.debian.org/tracker/CVE-2026-125192 
                        ffmpeg | CVE-2026-125170  | https://security-tracker.debian.org/tracker/CVE-2026-125170 
                        ffmpeg | CVE-2026-125181  | https://security-tracker.debian.org/tracker/CVE-2026-125181 
                        ffmpeg | CVE-2026-125176  | https://security-tracker.debian.org/tracker/CVE-2026-125176 
                        ffmpeg | CVE-2026-125104  | https://security-tracker.debian.org/tracker/CVE-2026-125104 
                        ffmpeg | CVE-2026-125175  | https://security-tracker.debian.org/tracker/CVE-2026-125175 
                        ffmpeg | CVE-2026-125191  | https://security-tracker.debian.org/tracker/CVE-2026-125191 
                        ffmpeg | CVE-2026-125174  | https://security-tracker.debian.org/tracker/CVE-2026-125174 
                        ffmpeg | CVE-2026-125190  | https://security-tracker.debian.org/tracker/CVE-2026-125190 
                        ffmpeg | CVE-2026-30998   | https://security-tracker.debian.org/tracker/CVE-2026-30998  
                        ffmpeg | CVE-2026-30997   | https://security-tracker.debian.org/tracker/CVE-2026-30997  
                        ffmpeg | CVE-2026-30999   | https://security-tracker.debian.org/tracker/CVE-2026-30999  
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                         grub2 | CVE-2025-61662   | https://security-tracker.debian.org/tracker/CVE-2025-61662  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                          gzip | CVE-2026-41991   | https://security-tracker.debian.org/tracker/CVE-2026-41991  
                          gzip | CVE-2026-41992   | https://security-tracker.debian.org/tracker/CVE-2026-41992  
                       haproxy | CVE-2026-33555   | https://security-tracker.debian.org/tracker/CVE-2026-33555  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
            libglib2-bootstrap | CVE-2026-58016   | https://security-tracker.debian.org/tracker/CVE-2026-58016  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-137057  | https://security-tracker.debian.org/tracker/CVE-2026-137057 
                     llama-cpp | CVE-2026-27940   | https://security-tracker.debian.org/tracker/CVE-2026-27940  
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                     llama-cpp | CVE-2026-43631   | https://security-tracker.debian.org/tracker/CVE-2026-43631  
                     llama-cpp | CVE-2026-43628   | https://security-tracker.debian.org/tracker/CVE-2026-43628  
                     llama-cpp | CVE-2026-43632   | https://security-tracker.debian.org/tracker/CVE-2026-43632  
                     llama-cpp | CVE-2026-43629   | https://security-tracker.debian.org/tracker/CVE-2026-43629  
                     llama-cpp | CVE-2026-43627   | https://security-tracker.debian.org/tracker/CVE-2026-43627  
                     llama-cpp | CVE-2026-116816  | https://security-tracker.debian.org/tracker/CVE-2026-116816 
                     llama-cpp | CVE-2026-34159   | https://security-tracker.debian.org/tracker/CVE-2026-34159  
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          nmap | CVE-2026-58058   | https://security-tracker.debian.org/tracker/CVE-2026-58058  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                   openvmtools | CVE-2022-31693   | https://security-tracker.debian.org/tracker/CVE-2022-31693  
                   openvmtools | CVE-2022-22943   | https://security-tracker.debian.org/tracker/CVE-2022-22943  
                   openvmtools | CVE-2023-20867   | https://security-tracker.debian.org/tracker/CVE-2023-20867  
                   openvmtools | CVE-2023-20900   | https://security-tracker.debian.org/tracker/CVE-2023-20900  
                   openvmtools | CVE-2023-34057   | https://security-tracker.debian.org/tracker/CVE-2023-34057  
                   openvmtools | CVE-2023-34058   | https://security-tracker.debian.org/tracker/CVE-2023-34058  
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                python-aiohttp | CVE-2026-47265   | https://security-tracker.debian.org/tracker/CVE-2026-47265  
                python-aiohttp | CVE-2026-69243   | https://security-tracker.debian.org/tracker/CVE-2026-69243  
                python-aiohttp | CVE-2026-69244   | https://security-tracker.debian.org/tracker/CVE-2026-69244  
                python-aiohttp | CVE-2026-111063  | https://security-tracker.debian.org/tracker/CVE-2026-111063 
                python-aiohttp | CVE-2026-111065  | https://security-tracker.debian.org/tracker/CVE-2026-111065 
                python-aiohttp | CVE-2026-111064  | https://security-tracker.debian.org/tracker/CVE-2026-111064 
                python-aiohttp | CVE-2026-111066  | https://security-tracker.debian.org/tracker/CVE-2026-111066 
                python-aiohttp | CVE-2026-54280   | https://security-tracker.debian.org/tracker/CVE-2026-54280  
                python-aiohttp | CVE-2026-54274   | https://security-tracker.debian.org/tracker/CVE-2026-54274  
                python-aiohttp | CVE-2026-54273   | https://security-tracker.debian.org/tracker/CVE-2026-54273  
                python-aiohttp | CVE-2026-54279   | https://security-tracker.debian.org/tracker/CVE-2026-54279  
                python-aiohttp | CVE-2026-54277   | https://security-tracker.debian.org/tracker/CVE-2026-54277  
                python-aiohttp | CVE-2026-54275   | https://security-tracker.debian.org/tracker/CVE-2026-54275  
                python-aiohttp | CVE-2026-54276   | https://security-tracker.debian.org/tracker/CVE-2026-54276  
                python-aiohttp | CVE-2026-54278   | https://security-tracker.debian.org/tracker/CVE-2026-54278  
                python-aiohttp | CVE-2026-128126  | https://security-tracker.debian.org/tracker/CVE-2026-128126 
                python-aiohttp | CVE-2026-128132  | https://security-tracker.debian.org/tracker/CVE-2026-128132 
                python-aiohttp | CVE-2026-128127  | https://security-tracker.debian.org/tracker/CVE-2026-128127 
                python-aiohttp | CVE-2026-128129  | https://security-tracker.debian.org/tracker/CVE-2026-128129 
                python-aiohttp | CVE-2026-128124  | https://security-tracker.debian.org/tracker/CVE-2026-128124 
                python-aiohttp | CVE-2026-128125  | https://security-tracker.debian.org/tracker/CVE-2026-128125 
                python-aiohttp | CVE-2026-111749  | https://security-tracker.debian.org/tracker/CVE-2026-111749 
                python-aiohttp | CVE-2026-111750  | https://security-tracker.debian.org/tracker/CVE-2026-111750 
                python-aiohttp | CVE-2026-111748  | https://security-tracker.debian.org/tracker/CVE-2026-111748 
                python-aiohttp | CVE-2026-123817  | https://security-tracker.debian.org/tracker/CVE-2026-123817 
                python-aiohttp | CVE-2026-34993   | https://security-tracker.debian.org/tracker/CVE-2026-34993  
                python-aiohttp | CVE-2026-50269   | https://security-tracker.debian.org/tracker/CVE-2026-50269  
               python-asyncssh | CVE-2026-45309   | https://security-tracker.debian.org/tracker/CVE-2026-45309  
                 python-dotenv | CVE-2026-28684   | https://security-tracker.debian.org/tracker/CVE-2026-28684  
                  python-ecdsa | CVE-2026-33936   | https://security-tracker.debian.org/tracker/CVE-2026-33936  
               python-httplib2 | CVE-2026-59939   | https://security-tracker.debian.org/tracker/CVE-2026-59939  
                   python-lxml | CVE-2026-41066   | https://security-tracker.debian.org/tracker/CVE-2026-41066  
              python-multipart | CVE-2026-53538   | https://security-tracker.debian.org/tracker/CVE-2026-53538  
              python-multipart | CVE-2026-53540   | https://security-tracker.debian.org/tracker/CVE-2026-53540  
              python-multipart | CVE-2026-53539   | https://security-tracker.debian.org/tracker/CVE-2026-53539  
              python-multipart | CVE-2026-53537   | https://security-tracker.debian.org/tracker/CVE-2026-53537  
              python-multipart | CVE-2026-40347   | https://security-tracker.debian.org/tracker/CVE-2026-40347  
                 python-pillow | CVE-2026-96778   | https://security-tracker.debian.org/tracker/CVE-2026-96778  
                 python-pillow | CVE-2026-54059   | https://security-tracker.debian.org/tracker/CVE-2026-54059  
                 python-pillow | CVE-2026-54058   | https://security-tracker.debian.org/tracker/CVE-2026-54058  
                 python-pillow | CVE-2026-54060   | https://security-tracker.debian.org/tracker/CVE-2026-54060  
                 python-pillow | CVE-2026-96640   | https://security-tracker.debian.org/tracker/CVE-2026-96640  
                 python-pillow | CVE-2026-96642   | https://security-tracker.debian.org/tracker/CVE-2026-96642  
                 python-pillow | CVE-2026-96637   | https://security-tracker.debian.org/tracker/CVE-2026-96637  
                 python-pillow | CVE-2026-96643   | https://security-tracker.debian.org/tracker/CVE-2026-96643  
                 python-pillow | CVE-2026-96644   | https://security-tracker.debian.org/tracker/CVE-2026-96644  
                 python-pillow | CVE-2026-96638   | https://security-tracker.debian.org/tracker/CVE-2026-96638  
                 python-pillow | CVE-2026-96641   | https://security-tracker.debian.org/tracker/CVE-2026-96641  
                 python-pillow | CVE-2026-96639   | https://security-tracker.debian.org/tracker/CVE-2026-96639  
                 python-pillow | CVE-2026-96636   | https://security-tracker.debian.org/tracker/CVE-2026-96636  
                 python-pillow | CVE-2026-112895  | https://security-tracker.debian.org/tracker/CVE-2026-112895 
                 python-pillow | CVE-2026-112898  | https://security-tracker.debian.org/tracker/CVE-2026-112898 
                 python-pillow | CVE-2026-112899  | https://security-tracker.debian.org/tracker/CVE-2026-112899 
                 python-pillow | CVE-2026-112896  | https://security-tracker.debian.org/tracker/CVE-2026-112896 
                 python-pillow | CVE-2026-112897  | https://security-tracker.debian.org/tracker/CVE-2026-112897 
                 python-pillow | CVE-2026-112894  | https://security-tracker.debian.org/tracker/CVE-2026-112894 
                 python-pillow | CVE-2026-112891  | https://security-tracker.debian.org/tracker/CVE-2026-112891 
                 python-pillow | CVE-2026-112893  | https://security-tracker.debian.org/tracker/CVE-2026-112893 
                 python-pillow | CVE-2026-112892  | https://security-tracker.debian.org/tracker/CVE-2026-112892 
                 python-pillow | CVE-2026-112400  | https://security-tracker.debian.org/tracker/CVE-2026-112400 
                 python-pillow | CVE-2026-112403  | https://security-tracker.debian.org/tracker/CVE-2026-112403 
                 python-pillow | CVE-2026-112401  | https://security-tracker.debian.org/tracker/CVE-2026-112401 
                 python-pillow | CVE-2026-112406  | https://security-tracker.debian.org/tracker/CVE-2026-112406 
                 python-pillow | CVE-2026-112405  | https://security-tracker.debian.org/tracker/CVE-2026-112405 
                 python-pillow | CVE-2026-112404  | https://security-tracker.debian.org/tracker/CVE-2026-112404 
                 python-pillow | CVE-2026-112402  | https://security-tracker.debian.org/tracker/CVE-2026-112402 
                 python-pillow | CVE-2026-55379   | https://security-tracker.debian.org/tracker/CVE-2026-55379  
                 python-pillow | CVE-2026-55380   | https://security-tracker.debian.org/tracker/CVE-2026-55380  
                 python-pillow | CVE-2026-112390  | https://security-tracker.debian.org/tracker/CVE-2026-112390 
                 python-pillow | CVE-2026-112397  | https://security-tracker.debian.org/tracker/CVE-2026-112397 
                 python-pillow | CVE-2026-112392  | https://security-tracker.debian.org/tracker/CVE-2026-112392 
                 python-pillow | CVE-2026-112393  | https://security-tracker.debian.org/tracker/CVE-2026-112393 
                 python-pillow | CVE-2026-112399  | https://security-tracker.debian.org/tracker/CVE-2026-112399 
                 python-pillow | CVE-2026-112394  | https://security-tracker.debian.org/tracker/CVE-2026-112394 
                 python-pillow | CVE-2026-112391  | https://security-tracker.debian.org/tracker/CVE-2026-112391 
                 python-pillow | CVE-2026-112395  | https://security-tracker.debian.org/tracker/CVE-2026-112395 
                 python-pillow | CVE-2026-112396  | https://security-tracker.debian.org/tracker/CVE-2026-112396 
                 python-pillow | CVE-2026-112398  | https://security-tracker.debian.org/tracker/CVE-2026-112398 
                 python-pillow | CVE-2026-59199   | https://security-tracker.debian.org/tracker/CVE-2026-59199  
                 python-pillow | CVE-2026-59198   | https://security-tracker.debian.org/tracker/CVE-2026-59198  
                 python-pillow | CVE-2026-59197   | https://security-tracker.debian.org/tracker/CVE-2026-59197  
                 python-pillow | CVE-2026-40192   | https://security-tracker.debian.org/tracker/CVE-2026-40192  
                 python-pillow | CVE-2026-112902  | https://security-tracker.debian.org/tracker/CVE-2026-112902 
                 python-pillow | CVE-2026-112901  | https://security-tracker.debian.org/tracker/CVE-2026-112901 
                 python-pillow | CVE-2026-112900  | https://security-tracker.debian.org/tracker/CVE-2026-112900 
                 python-pillow | CVE-2026-55798   | https://security-tracker.debian.org/tracker/CVE-2026-55798  
                 python-pillow | CVE-2026-42311   | https://security-tracker.debian.org/tracker/CVE-2026-42311  
                 python-pillow | CVE-2026-42310   | https://security-tracker.debian.org/tracker/CVE-2026-42310  
                 python-pillow | CVE-2026-42309   | https://security-tracker.debian.org/tracker/CVE-2026-42309  
                 python-pillow | CVE-2026-42308   | https://security-tracker.debian.org/tracker/CVE-2026-42308  
                 python-pillow | CVE-2026-114501  | https://security-tracker.debian.org/tracker/CVE-2026-114501 
                 python-pillow | CVE-2026-25990   | https://security-tracker.debian.org/tracker/CVE-2026-25990  
                 python-pillow | CVE-2026-59200   | https://security-tracker.debian.org/tracker/CVE-2026-59200  
                 python-pillow | CVE-2026-59203   | https://security-tracker.debian.org/tracker/CVE-2026-59203  
                 python-pillow | CVE-2026-59205   | https://security-tracker.debian.org/tracker/CVE-2026-59205  
                 python-pillow | CVE-2026-59204   | https://security-tracker.debian.org/tracker/CVE-2026-59204  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                  python-pyjwt | CVE-2026-102275  | https://security-tracker.debian.org/tracker/CVE-2026-102275 
                  python-pyjwt | CVE-2026-102271  | https://security-tracker.debian.org/tracker/CVE-2026-102271 
                  python-pyjwt | CVE-2026-102274  | https://security-tracker.debian.org/tracker/CVE-2026-102274 
                  python-pyjwt | CVE-2026-102269  | https://security-tracker.debian.org/tracker/CVE-2026-102269 
                  python-pyjwt | CVE-2026-102268  | https://security-tracker.debian.org/tracker/CVE-2026-102268 
                  python-pyjwt | CVE-2026-102267  | https://security-tracker.debian.org/tracker/CVE-2026-102267 
                  python-pyjwt | CVE-2026-102270  | https://security-tracker.debian.org/tracker/CVE-2026-102270 
                  python-pyjwt | CVE-2026-48522   | https://security-tracker.debian.org/tracker/CVE-2026-48522  
                  python-pyjwt | CVE-2026-48524   | https://security-tracker.debian.org/tracker/CVE-2026-48524  
                  python-pyjwt | CVE-2026-48526   | https://security-tracker.debian.org/tracker/CVE-2026-48526  
                  python-pyjwt | CVE-2026-48525   | https://security-tracker.debian.org/tracker/CVE-2026-48525  
                  python-pyjwt | CVE-2026-48523   | https://security-tracker.debian.org/tracker/CVE-2026-48523  
                  python-pyjwt | CVE-2026-103001  | https://security-tracker.debian.org/tracker/CVE-2026-103001 
                  python-pyjwt | CVE-2026-101917  | https://security-tracker.debian.org/tracker/CVE-2026-101917 
                  python-pyjwt | CVE-2026-101918  | https://security-tracker.debian.org/tracker/CVE-2026-101918 
              python-starlette | CVE-2026-54282   | https://security-tracker.debian.org/tracker/CVE-2026-54282  
              python-starlette | CVE-2026-54283   | https://security-tracker.debian.org/tracker/CVE-2026-54283  
                python-urllib3 | CVE-2026-97688   | https://security-tracker.debian.org/tracker/CVE-2026-97688  
                python-urllib3 | CVE-2026-97689   | https://security-tracker.debian.org/tracker/CVE-2026-97689  
                python-urllib3 | CVE-2026-97687   | https://security-tracker.debian.org/tracker/CVE-2026-97687  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                        sqlite | CVE-2026-119379  | https://security-tracker.debian.org/tracker/CVE-2026-119379 
                        sqlite | CVE-2026-119377  | https://security-tracker.debian.org/tracker/CVE-2026-119377 
                        sqlite | CVE-2026-119376  | https://security-tracker.debian.org/tracker/CVE-2026-119376 
                        sqlite | CVE-2026-119371  | https://security-tracker.debian.org/tracker/CVE-2026-119371 
                        sqlite | CVE-2026-119373  | https://security-tracker.debian.org/tracker/CVE-2026-119373 
                        sqlite | CVE-2026-119375  | https://security-tracker.debian.org/tracker/CVE-2026-119375 
                        sqlite | CVE-2026-119378  | https://security-tracker.debian.org/tracker/CVE-2026-119378 
                        sqlite | CVE-2026-119374  | https://security-tracker.debian.org/tracker/CVE-2026-119374 
                        sqlite | CVE-2026-119372  | https://security-tracker.debian.org/tracker/CVE-2026-119372 
                        sqlite | CVE-2026-119591  | https://security-tracker.debian.org/tracker/CVE-2026-119591 
                        sqlite | CVE-2026-119586  | https://security-tracker.debian.org/tracker/CVE-2026-119586 
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                       systemd | CVE-2026-40223   | https://security-tracker.debian.org/tracker/CVE-2026-40223  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                       unbound | CVE-2026-131913  | https://security-tracker.debian.org/tracker/CVE-2026-131913 
                       unbound | CVE-2026-109125  | https://security-tracker.debian.org/tracker/CVE-2026-109125 
                       unbound | CVE-2026-35501   | https://security-tracker.debian.org/tracker/CVE-2026-35501  
                       unbound | CVE-2026-134909  | https://security-tracker.debian.org/tracker/CVE-2026-134909 
                       unbound | CVE-2026-134912  | https://security-tracker.debian.org/tracker/CVE-2026-134912 
                       unbound | CVE-2026-134918  | https://security-tracker.debian.org/tracker/CVE-2026-134918 
                       unbound | CVE-2026-97206   | https://security-tracker.debian.org/tracker/CVE-2026-97206  
                       unbound | CVE-2026-133572  | https://security-tracker.debian.org/tracker/CVE-2026-133572 
                       unbound | CVE-2026-133569  | https://security-tracker.debian.org/tracker/CVE-2026-133569 
                       unbound | CVE-2026-133557  | https://security-tracker.debian.org/tracker/CVE-2026-133557 
                       unbound | CVE-2026-96405   | https://security-tracker.debian.org/tracker/CVE-2026-96405  
                       unbound | CVE-2026-50106   | https://security-tracker.debian.org/tracker/CVE-2026-50106  
                       unbound | CVE-2026-129515  | https://security-tracker.debian.org/tracker/CVE-2026-129515 
                       unbound | CVE-2026-137154  | https://security-tracker.debian.org/tracker/CVE-2026-137154 
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                    util-linux | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                         wget2 | CVE-2026-1858    | https://security-tracker.debian.org/tracker/CVE-2026-1858   
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2025.02.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                        assimp | CVE-2025-11275   | https://security-tracker.debian.org/tracker/CVE-2025-11275  
                        assimp | CVE-2025-11277   | https://security-tracker.debian.org/tracker/CVE-2025-11277  
                        assimp | CVE-2025-11274   | https://security-tracker.debian.org/tracker/CVE-2025-11274  
                        assimp | CVE-2025-15538   | https://security-tracker.debian.org/tracker/CVE-2025-15538  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
                      binutils | CVE-2025-5245    | https://security-tracker.debian.org/tracker/CVE-2025-5245   
                      binutils | CVE-2025-5244    | https://security-tracker.debian.org/tracker/CVE-2025-5244   
                      binutils | CVE-2025-0840    | https://security-tracker.debian.org/tracker/CVE-2025-0840   
                      binutils | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
                      binutils | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
                      binutils | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
                      binutils | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
                      binutils | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
                      binutils | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
                      binutils | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
                      binutils | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
           binutils-bare-metal | CVE-2025-8225    | https://security-tracker.debian.org/tracker/CVE-2025-8225   
           binutils-bare-metal | CVE-2025-8224    | https://security-tracker.debian.org/tracker/CVE-2025-8224   
           binutils-bare-metal | CVE-2025-5245    | https://security-tracker.debian.org/tracker/CVE-2025-5245   
           binutils-bare-metal | CVE-2025-5244    | https://security-tracker.debian.org/tracker/CVE-2025-5244   
           binutils-bare-metal | CVE-2025-1153    | https://security-tracker.debian.org/tracker/CVE-2025-1153   
           binutils-bare-metal | CVE-2025-3198    | https://security-tracker.debian.org/tracker/CVE-2025-3198   
           binutils-bare-metal | CVE-2025-69646   | https://security-tracker.debian.org/tracker/CVE-2025-69646  
           binutils-bare-metal | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
           binutils-bare-metal | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
           binutils-bare-metal | CVE-2025-69645   | https://security-tracker.debian.org/tracker/CVE-2025-69645  
           binutils-bare-metal | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
           binutils-bare-metal | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
           binutils-bare-metal | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
           binutils-bare-metal | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
           binutils-bare-metal | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
           binutils-bare-metal | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                       bitcoin | CVE-2025-54605   | https://security-tracker.debian.org/tracker/CVE-2025-54605  
                       bitcoin | CVE-2025-54604   | https://security-tracker.debian.org/tracker/CVE-2025-54604  
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                      bpftrace | CVE-2024-2313    | https://security-tracker.debian.org/tracker/CVE-2024-2313   
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                     coreutils | CVE-2026-56391   | https://security-tracker.debian.org/tracker/CVE-2026-56391  
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        dhcpcd | CVE-2026-56113   | https://security-tracker.debian.org/tracker/CVE-2026-56113  
                        dhcpcd | CVE-2026-56114   | https://security-tracker.debian.org/tracker/CVE-2026-56114  
                        dhcpcd | CVE-2026-56116   | https://security-tracker.debian.org/tracker/CVE-2026-56116  
                        dhcpcd | CVE-2026-56117   | https://security-tracker.debian.org/tracker/CVE-2026-56117  
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                 docker-engine | CVE-2026-41568   | https://security-tracker.debian.org/tracker/CVE-2026-41568  
                 docker-engine | CVE-2026-42306   | https://security-tracker.debian.org/tracker/CVE-2026-42306  
                      domoticz | CVE-2026-1001    | https://security-tracker.debian.org/tracker/CVE-2026-1001   
                       dovecot | CVE-2025-59032   | https://security-tracker.debian.org/tracker/CVE-2025-59032  
                       dovecot | CVE-2025-59028   | https://security-tracker.debian.org/tracker/CVE-2025-59028  
                       dovecot | CVE-2025-59031   | https://security-tracker.debian.org/tracker/CVE-2025-59031  
                       dovecot | CVE-2026-33603   | https://security-tracker.debian.org/tracker/CVE-2026-33603  
                       dovecot | CVE-2026-0394    | https://security-tracker.debian.org/tracker/CVE-2026-0394   
                       dovecot | CVE-2026-40016   | https://security-tracker.debian.org/tracker/CVE-2026-40016  
                       dovecot | CVE-2026-40020   | https://security-tracker.debian.org/tracker/CVE-2026-40020  
                       dovecot | CVE-2026-42006   | https://security-tracker.debian.org/tracker/CVE-2026-42006  
                       dovecot | CVE-2026-24031   | https://security-tracker.debian.org/tracker/CVE-2026-24031  
                       dovecot | CVE-2026-27857   | https://security-tracker.debian.org/tracker/CVE-2026-27857  
                       dovecot | CVE-2026-27855   | https://security-tracker.debian.org/tracker/CVE-2026-27855  
                       dovecot | CVE-2026-27858   | https://security-tracker.debian.org/tracker/CVE-2026-27858  
                       dovecot | CVE-2026-27856   | https://security-tracker.debian.org/tracker/CVE-2026-27856  
                       dovecot | CVE-2026-27860   | https://security-tracker.debian.org/tracker/CVE-2026-27860  
                       dovecot | CVE-2026-27851   | https://security-tracker.debian.org/tracker/CVE-2026-27851  
                       dovecot | CVE-2026-27859   | https://security-tracker.debian.org/tracker/CVE-2026-27859  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2023-50007   | https://security-tracker.debian.org/tracker/CVE-2023-50007  
                        ffmpeg | CVE-2023-50008   | https://security-tracker.debian.org/tracker/CVE-2023-50008  
                        ffmpeg | CVE-2023-50009   | https://security-tracker.debian.org/tracker/CVE-2023-50009  
                        ffmpeg | CVE-2023-50010   | https://security-tracker.debian.org/tracker/CVE-2023-50010  
                        ffmpeg | CVE-2023-49502   | https://security-tracker.debian.org/tracker/CVE-2023-49502  
                        ffmpeg | CVE-2024-31585   | https://security-tracker.debian.org/tracker/CVE-2024-31585  
                        ffmpeg | CVE-2024-31582   | https://security-tracker.debian.org/tracker/CVE-2024-31582  
                        ffmpeg | CVE-2024-31578   | https://security-tracker.debian.org/tracker/CVE-2024-31578  
                        ffmpeg | CVE-2025-12343   | https://security-tracker.debian.org/tracker/CVE-2025-12343  
                        ffmpeg | CVE-2025-1373    | https://security-tracker.debian.org/tracker/CVE-2025-1373   
                        ffmpeg | CVE-2025-10256   | https://security-tracker.debian.org/tracker/CVE-2025-10256  
                        ffmpeg | CVE-2025-1594    | https://security-tracker.debian.org/tracker/CVE-2025-1594   
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-151039  | https://security-tracker.debian.org/tracker/CVE-2026-151039 
                        ffmpeg | CVE-2026-151025  | https://security-tracker.debian.org/tracker/CVE-2026-151025 
                        ffmpeg | CVE-2026-151026  | https://security-tracker.debian.org/tracker/CVE-2026-151026 
                        ffmpeg | CVE-2026-151043  | https://security-tracker.debian.org/tracker/CVE-2026-151043 
                        ffmpeg | CVE-2026-151032  | https://security-tracker.debian.org/tracker/CVE-2026-151032 
                        ffmpeg | CVE-2026-151040  | https://security-tracker.debian.org/tracker/CVE-2026-151040 
                        ffmpeg | CVE-2026-151045  | https://security-tracker.debian.org/tracker/CVE-2026-151045 
                        ffmpeg | CVE-2026-151031  | https://security-tracker.debian.org/tracker/CVE-2026-151031 
                        ffmpeg | CVE-2026-151022  | https://security-tracker.debian.org/tracker/CVE-2026-151022 
                        ffmpeg | CVE-2026-151041  | https://security-tracker.debian.org/tracker/CVE-2026-151041 
                        ffmpeg | CVE-2026-151044  | https://security-tracker.debian.org/tracker/CVE-2026-151044 
                        ffmpeg | CVE-2026-151033  | https://security-tracker.debian.org/tracker/CVE-2026-151033 
                        ffmpeg | CVE-2026-151042  | https://security-tracker.debian.org/tracker/CVE-2026-151042 
                        ffmpeg | CVE-2026-151036  | https://security-tracker.debian.org/tracker/CVE-2026-151036 
                        ffmpeg | CVE-2026-151020  | https://security-tracker.debian.org/tracker/CVE-2026-151020 
                        ffmpeg | CVE-2026-151035  | https://security-tracker.debian.org/tracker/CVE-2026-151035 
                        ffmpeg | CVE-2026-151028  | https://security-tracker.debian.org/tracker/CVE-2026-151028 
                        ffmpeg | CVE-2026-151029  | https://security-tracker.debian.org/tracker/CVE-2026-151029 
                        ffmpeg | CVE-2026-151021  | https://security-tracker.debian.org/tracker/CVE-2026-151021 
                        ffmpeg | CVE-2026-151024  | https://security-tracker.debian.org/tracker/CVE-2026-151024 
                        ffmpeg | CVE-2026-151018  | https://security-tracker.debian.org/tracker/CVE-2026-151018 
                        ffmpeg | CVE-2026-151019  | https://security-tracker.debian.org/tracker/CVE-2026-151019 
                        ffmpeg | CVE-2026-151034  | https://security-tracker.debian.org/tracker/CVE-2026-151034 
                        ffmpeg | CVE-2026-151038  | https://security-tracker.debian.org/tracker/CVE-2026-151038 
                        ffmpeg | CVE-2026-151023  | https://security-tracker.debian.org/tracker/CVE-2026-151023 
                        ffmpeg | CVE-2026-151037  | https://security-tracker.debian.org/tracker/CVE-2026-151037 
                        ffmpeg | CVE-2026-64834   | https://security-tracker.debian.org/tracker/CVE-2026-64834  
                        ffmpeg | CVE-2026-64835   | https://security-tracker.debian.org/tracker/CVE-2026-64835  
                        ffmpeg | CVE-2026-64832   | https://security-tracker.debian.org/tracker/CVE-2026-64832  
                        ffmpeg | CVE-2026-64833   | https://security-tracker.debian.org/tracker/CVE-2026-64833  
                        ffmpeg | CVE-2026-64830   | https://security-tracker.debian.org/tracker/CVE-2026-64830  
                        ffmpeg | CVE-2026-30754   | https://security-tracker.debian.org/tracker/CVE-2026-30754  
                        ffmpeg | CVE-2026-96611   | https://security-tracker.debian.org/tracker/CVE-2026-96611  
                        ffmpeg | CVE-2026-137907  | https://security-tracker.debian.org/tracker/CVE-2026-137907 
                        ffmpeg | CVE-2026-137906  | https://security-tracker.debian.org/tracker/CVE-2026-137906 
                        ffmpeg | CVE-2026-137905  | https://security-tracker.debian.org/tracker/CVE-2026-137905 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-65706   | https://security-tracker.debian.org/tracker/CVE-2026-65706  
                        ffmpeg | CVE-2026-65704   | https://security-tracker.debian.org/tracker/CVE-2026-65704  
                        ffmpeg | CVE-2026-65703   | https://security-tracker.debian.org/tracker/CVE-2026-65703  
                        ffmpeg | CVE-2026-65705   | https://security-tracker.debian.org/tracker/CVE-2026-65705  
                        ffmpeg | CVE-2026-52297   | https://security-tracker.debian.org/tracker/CVE-2026-52297  
                        ffmpeg | CVE-2026-52296   | https://security-tracker.debian.org/tracker/CVE-2026-52296  
                        ffmpeg | CVE-2026-52295   | https://security-tracker.debian.org/tracker/CVE-2026-52295  
                        ffmpeg | CVE-2026-66037   | https://security-tracker.debian.org/tracker/CVE-2026-66037  
                        ffmpeg | CVE-2026-66039   | https://security-tracker.debian.org/tracker/CVE-2026-66039  
                        ffmpeg | CVE-2026-66040   | https://security-tracker.debian.org/tracker/CVE-2026-66040  
                        ffmpeg | CVE-2026-66036   | https://security-tracker.debian.org/tracker/CVE-2026-66036  
                        ffmpeg | CVE-2026-66038   | https://security-tracker.debian.org/tracker/CVE-2026-66038  
                        ffmpeg | CVE-2026-40962   | https://security-tracker.debian.org/tracker/CVE-2026-40962  
                        ffmpeg | CVE-2026-125203  | https://security-tracker.debian.org/tracker/CVE-2026-125203 
                        ffmpeg | CVE-2026-125226  | https://security-tracker.debian.org/tracker/CVE-2026-125226 
                        ffmpeg | CVE-2026-125227  | https://security-tracker.debian.org/tracker/CVE-2026-125227 
                        ffmpeg | CVE-2026-125201  | https://security-tracker.debian.org/tracker/CVE-2026-125201 
                        ffmpeg | CVE-2026-125257  | https://security-tracker.debian.org/tracker/CVE-2026-125257 
                        ffmpeg | CVE-2026-125206  | https://security-tracker.debian.org/tracker/CVE-2026-125206 
                        ffmpeg | CVE-2026-125216  | https://security-tracker.debian.org/tracker/CVE-2026-125216 
                        ffmpeg | CVE-2026-125261  | https://security-tracker.debian.org/tracker/CVE-2026-125261 
                        ffmpeg | CVE-2026-125209  | https://security-tracker.debian.org/tracker/CVE-2026-125209 
                        ffmpeg | CVE-2026-125250  | https://security-tracker.debian.org/tracker/CVE-2026-125250 
                        ffmpeg | CVE-2026-125242  | https://security-tracker.debian.org/tracker/CVE-2026-125242 
                        ffmpeg | CVE-2026-125204  | https://security-tracker.debian.org/tracker/CVE-2026-125204 
                        ffmpeg | CVE-2026-125245  | https://security-tracker.debian.org/tracker/CVE-2026-125245 
                        ffmpeg | CVE-2026-125231  | https://security-tracker.debian.org/tracker/CVE-2026-125231 
                        ffmpeg | CVE-2026-125264  | https://security-tracker.debian.org/tracker/CVE-2026-125264 
                        ffmpeg | CVE-2026-125266  | https://security-tracker.debian.org/tracker/CVE-2026-125266 
                        ffmpeg | CVE-2026-125267  | https://security-tracker.debian.org/tracker/CVE-2026-125267 
                        ffmpeg | CVE-2026-125224  | https://security-tracker.debian.org/tracker/CVE-2026-125224 
                        ffmpeg | CVE-2026-125260  | https://security-tracker.debian.org/tracker/CVE-2026-125260 
                        ffmpeg | CVE-2026-125259  | https://security-tracker.debian.org/tracker/CVE-2026-125259 
                        ffmpeg | CVE-2026-125221  | https://security-tracker.debian.org/tracker/CVE-2026-125221 
                        ffmpeg | CVE-2026-125210  | https://security-tracker.debian.org/tracker/CVE-2026-125210 
                        ffmpeg | CVE-2026-125240  | https://security-tracker.debian.org/tracker/CVE-2026-125240 
                        ffmpeg | CVE-2026-125214  | https://security-tracker.debian.org/tracker/CVE-2026-125214 
                        ffmpeg | CVE-2026-125255  | https://security-tracker.debian.org/tracker/CVE-2026-125255 
                        ffmpeg | CVE-2026-125235  | https://security-tracker.debian.org/tracker/CVE-2026-125235 
                        ffmpeg | CVE-2026-125205  | https://security-tracker.debian.org/tracker/CVE-2026-125205 
                        ffmpeg | CVE-2026-125244  | https://security-tracker.debian.org/tracker/CVE-2026-125244 
                        ffmpeg | CVE-2026-125238  | https://security-tracker.debian.org/tracker/CVE-2026-125238 
                        ffmpeg | CVE-2026-125239  | https://security-tracker.debian.org/tracker/CVE-2026-125239 
                        ffmpeg | CVE-2026-125241  | https://security-tracker.debian.org/tracker/CVE-2026-125241 
                        ffmpeg | CVE-2026-125217  | https://security-tracker.debian.org/tracker/CVE-2026-125217 
                        ffmpeg | CVE-2026-125202  | https://security-tracker.debian.org/tracker/CVE-2026-125202 
                        ffmpeg | CVE-2026-125268  | https://security-tracker.debian.org/tracker/CVE-2026-125268 
                        ffmpeg | CVE-2026-125208  | https://security-tracker.debian.org/tracker/CVE-2026-125208 
                        ffmpeg | CVE-2026-125254  | https://security-tracker.debian.org/tracker/CVE-2026-125254 
                        ffmpeg | CVE-2026-125222  | https://security-tracker.debian.org/tracker/CVE-2026-125222 
                        ffmpeg | CVE-2026-125213  | https://security-tracker.debian.org/tracker/CVE-2026-125213 
                        ffmpeg | CVE-2026-125246  | https://security-tracker.debian.org/tracker/CVE-2026-125246 
                        ffmpeg | CVE-2026-125211  | https://security-tracker.debian.org/tracker/CVE-2026-125211 
                        ffmpeg | CVE-2026-125243  | https://security-tracker.debian.org/tracker/CVE-2026-125243 
                        ffmpeg | CVE-2026-125225  | https://security-tracker.debian.org/tracker/CVE-2026-125225 
                        ffmpeg | CVE-2026-125232  | https://security-tracker.debian.org/tracker/CVE-2026-125232 
                        ffmpeg | CVE-2026-125230  | https://security-tracker.debian.org/tracker/CVE-2026-125230 
                        ffmpeg | CVE-2026-125219  | https://security-tracker.debian.org/tracker/CVE-2026-125219 
                        ffmpeg | CVE-2026-125251  | https://security-tracker.debian.org/tracker/CVE-2026-125251 
                        ffmpeg | CVE-2026-125256  | https://security-tracker.debian.org/tracker/CVE-2026-125256 
                        ffmpeg | CVE-2026-125258  | https://security-tracker.debian.org/tracker/CVE-2026-125258 
                        ffmpeg | CVE-2026-125252  | https://security-tracker.debian.org/tracker/CVE-2026-125252 
                        ffmpeg | CVE-2026-125270  | https://security-tracker.debian.org/tracker/CVE-2026-125270 
                        ffmpeg | CVE-2026-125262  | https://security-tracker.debian.org/tracker/CVE-2026-125262 
                        ffmpeg | CVE-2026-125269  | https://security-tracker.debian.org/tracker/CVE-2026-125269 
                        ffmpeg | CVE-2026-125207  | https://security-tracker.debian.org/tracker/CVE-2026-125207 
                        ffmpeg | CVE-2026-125228  | https://security-tracker.debian.org/tracker/CVE-2026-125228 
                        ffmpeg | CVE-2026-125247  | https://security-tracker.debian.org/tracker/CVE-2026-125247 
                        ffmpeg | CVE-2026-125212  | https://security-tracker.debian.org/tracker/CVE-2026-125212 
                        ffmpeg | CVE-2026-125218  | https://security-tracker.debian.org/tracker/CVE-2026-125218 
                        ffmpeg | CVE-2026-125200  | https://security-tracker.debian.org/tracker/CVE-2026-125200 
                        ffmpeg | CVE-2026-125220  | https://security-tracker.debian.org/tracker/CVE-2026-125220 
                        ffmpeg | CVE-2026-125265  | https://security-tracker.debian.org/tracker/CVE-2026-125265 
                        ffmpeg | CVE-2026-125229  | https://security-tracker.debian.org/tracker/CVE-2026-125229 
                        ffmpeg | CVE-2026-125236  | https://security-tracker.debian.org/tracker/CVE-2026-125236 
                        ffmpeg | CVE-2026-125233  | https://security-tracker.debian.org/tracker/CVE-2026-125233 
                        ffmpeg | CVE-2026-125253  | https://security-tracker.debian.org/tracker/CVE-2026-125253 
                        ffmpeg | CVE-2026-125234  | https://security-tracker.debian.org/tracker/CVE-2026-125234 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                        ffmpeg | CVE-2026-107696  | https://security-tracker.debian.org/tracker/CVE-2026-107696 
                        ffmpeg | CVE-2026-107675  | https://security-tracker.debian.org/tracker/CVE-2026-107675 
                        ffmpeg | CVE-2026-107698  | https://security-tracker.debian.org/tracker/CVE-2026-107698 
                        ffmpeg | CVE-2026-107676  | https://security-tracker.debian.org/tracker/CVE-2026-107676 
                        ffmpeg | CVE-2026-107695  | https://security-tracker.debian.org/tracker/CVE-2026-107695 
                        ffmpeg | CVE-2026-107678  | https://security-tracker.debian.org/tracker/CVE-2026-107678 
                        ffmpeg | CVE-2026-107677  | https://security-tracker.debian.org/tracker/CVE-2026-107677 
                        ffmpeg | CVE-2026-107660  | https://security-tracker.debian.org/tracker/CVE-2026-107660 
                        ffmpeg | CVE-2026-107697  | https://security-tracker.debian.org/tracker/CVE-2026-107697 
                        ffmpeg | CVE-2026-70631   | https://security-tracker.debian.org/tracker/CVE-2026-70631  
                        ffmpeg | CVE-2026-70628   | https://security-tracker.debian.org/tracker/CVE-2026-70628  
                        ffmpeg | CVE-2026-70630   | https://security-tracker.debian.org/tracker/CVE-2026-70630  
                        ffmpeg | CVE-2026-70629   | https://security-tracker.debian.org/tracker/CVE-2026-70629  
                        ffmpeg | CVE-2026-70632   | https://security-tracker.debian.org/tracker/CVE-2026-70632  
                        ffmpeg | CVE-2026-125070  | https://security-tracker.debian.org/tracker/CVE-2026-125070 
                        ffmpeg | CVE-2026-125064  | https://security-tracker.debian.org/tracker/CVE-2026-125064 
                        ffmpeg | CVE-2026-125073  | https://security-tracker.debian.org/tracker/CVE-2026-125073 
                        ffmpeg | CVE-2026-125068  | https://security-tracker.debian.org/tracker/CVE-2026-125068 
                        ffmpeg | CVE-2026-125069  | https://security-tracker.debian.org/tracker/CVE-2026-125069 
                        ffmpeg | CVE-2026-125067  | https://security-tracker.debian.org/tracker/CVE-2026-125067 
                        ffmpeg | CVE-2026-125097  | https://security-tracker.debian.org/tracker/CVE-2026-125097 
                        ffmpeg | CVE-2026-125065  | https://security-tracker.debian.org/tracker/CVE-2026-125065 
                        ffmpeg | CVE-2026-125099  | https://security-tracker.debian.org/tracker/CVE-2026-125099 
                        ffmpeg | CVE-2026-125071  | https://security-tracker.debian.org/tracker/CVE-2026-125071 
                        ffmpeg | CVE-2026-125096  | https://security-tracker.debian.org/tracker/CVE-2026-125096 
                        ffmpeg | CVE-2026-125066  | https://security-tracker.debian.org/tracker/CVE-2026-125066 
                        ffmpeg | CVE-2026-125098  | https://security-tracker.debian.org/tracker/CVE-2026-125098 
                        ffmpeg | CVE-2026-125095  | https://security-tracker.debian.org/tracker/CVE-2026-125095 
                        ffmpeg | CVE-2026-125072  | https://security-tracker.debian.org/tracker/CVE-2026-125072 
                        ffmpeg | CVE-2026-125102  | https://security-tracker.debian.org/tracker/CVE-2026-125102 
                        ffmpeg | CVE-2026-125178  | https://security-tracker.debian.org/tracker/CVE-2026-125178 
                        ffmpeg | CVE-2026-125185  | https://security-tracker.debian.org/tracker/CVE-2026-125185 
                        ffmpeg | CVE-2026-125177  | https://security-tracker.debian.org/tracker/CVE-2026-125177 
                        ffmpeg | CVE-2026-125186  | https://security-tracker.debian.org/tracker/CVE-2026-125186 
                        ffmpeg | CVE-2026-125179  | https://security-tracker.debian.org/tracker/CVE-2026-125179 
                        ffmpeg | CVE-2026-125194  | https://security-tracker.debian.org/tracker/CVE-2026-125194 
                        ffmpeg | CVE-2026-125188  | https://security-tracker.debian.org/tracker/CVE-2026-125188 
                        ffmpeg | CVE-2026-125171  | https://security-tracker.debian.org/tracker/CVE-2026-125171 
                        ffmpeg | CVE-2026-125182  | https://security-tracker.debian.org/tracker/CVE-2026-125182 
                        ffmpeg | CVE-2026-125183  | https://security-tracker.debian.org/tracker/CVE-2026-125183 
                        ffmpeg | CVE-2026-125197  | https://security-tracker.debian.org/tracker/CVE-2026-125197 
                        ffmpeg | CVE-2026-125103  | https://security-tracker.debian.org/tracker/CVE-2026-125103 
                        ffmpeg | CVE-2026-125101  | https://security-tracker.debian.org/tracker/CVE-2026-125101 
                        ffmpeg | CVE-2026-125187  | https://security-tracker.debian.org/tracker/CVE-2026-125187 
                        ffmpeg | CVE-2026-125193  | https://security-tracker.debian.org/tracker/CVE-2026-125193 
                        ffmpeg | CVE-2026-125198  | https://security-tracker.debian.org/tracker/CVE-2026-125198 
                        ffmpeg | CVE-2026-125184  | https://security-tracker.debian.org/tracker/CVE-2026-125184 
                        ffmpeg | CVE-2026-125100  | https://security-tracker.debian.org/tracker/CVE-2026-125100 
                        ffmpeg | CVE-2026-125195  | https://security-tracker.debian.org/tracker/CVE-2026-125195 
                        ffmpeg | CVE-2026-125192  | https://security-tracker.debian.org/tracker/CVE-2026-125192 
                        ffmpeg | CVE-2026-125170  | https://security-tracker.debian.org/tracker/CVE-2026-125170 
                        ffmpeg | CVE-2026-125181  | https://security-tracker.debian.org/tracker/CVE-2026-125181 
                        ffmpeg | CVE-2026-125176  | https://security-tracker.debian.org/tracker/CVE-2026-125176 
                        ffmpeg | CVE-2026-125104  | https://security-tracker.debian.org/tracker/CVE-2026-125104 
                        ffmpeg | CVE-2026-125175  | https://security-tracker.debian.org/tracker/CVE-2026-125175 
                        ffmpeg | CVE-2026-125191  | https://security-tracker.debian.org/tracker/CVE-2026-125191 
                        ffmpeg | CVE-2026-125174  | https://security-tracker.debian.org/tracker/CVE-2026-125174 
                        ffmpeg | CVE-2026-125190  | https://security-tracker.debian.org/tracker/CVE-2026-125190 
                        ffmpeg | CVE-2026-30998   | https://security-tracker.debian.org/tracker/CVE-2026-30998  
                        ffmpeg | CVE-2026-30997   | https://security-tracker.debian.org/tracker/CVE-2026-30997  
                        ffmpeg | CVE-2026-30999   | https://security-tracker.debian.org/tracker/CVE-2026-30999  
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                    fluent-bit | CVE-2025-29477   | https://security-tracker.debian.org/tracker/CVE-2025-29477  
                    fluent-bit | CVE-2025-29478   | https://security-tracker.debian.org/tracker/CVE-2025-29478  
                         forge | CVE-2025-66030   | https://security-tracker.debian.org/tracker/CVE-2025-66030  
                         forge | CVE-2025-66031   | https://security-tracker.debian.org/tracker/CVE-2025-66031  
                         forge | CVE-2025-12816   | https://security-tracker.debian.org/tracker/CVE-2025-12816  
                         forge | CVE-2026-118776  | https://security-tracker.debian.org/tracker/CVE-2026-118776 
                         forge | CVE-2026-118782  | https://security-tracker.debian.org/tracker/CVE-2026-118782 
                         forge | CVE-2026-118777  | https://security-tracker.debian.org/tracker/CVE-2026-118777 
                         forge | CVE-2026-118779  | https://security-tracker.debian.org/tracker/CVE-2026-118779 
                         forge | CVE-2026-118775  | https://security-tracker.debian.org/tracker/CVE-2026-118775 
                         forge | CVE-2026-118780  | https://security-tracker.debian.org/tracker/CVE-2026-118780 
                         forge | CVE-2026-118778  | https://security-tracker.debian.org/tracker/CVE-2026-118778 
                         forge | CVE-2026-118774  | https://security-tracker.debian.org/tracker/CVE-2026-118774 
                         forge | CVE-2026-118781  | https://security-tracker.debian.org/tracker/CVE-2026-118781 
                         forge | CVE-2026-33891   | https://security-tracker.debian.org/tracker/CVE-2026-33891  
                         forge | CVE-2026-33896   | https://security-tracker.debian.org/tracker/CVE-2026-33896  
                         forge | CVE-2026-33895   | https://security-tracker.debian.org/tracker/CVE-2026-33895  
                         forge | CVE-2026-33894   | https://security-tracker.debian.org/tracker/CVE-2026-33894  
                         forge | CVE-2026-119190  | https://security-tracker.debian.org/tracker/CVE-2026-119190 
                         forge | CVE-2026-119186  | https://security-tracker.debian.org/tracker/CVE-2026-119186 
                         forge | CVE-2026-119191  | https://security-tracker.debian.org/tracker/CVE-2026-119191 
                         forge | CVE-2026-119187  | https://security-tracker.debian.org/tracker/CVE-2026-119187 
                         forge | CVE-2026-119189  | https://security-tracker.debian.org/tracker/CVE-2026-119189 
                         forge | CVE-2026-119188  | https://security-tracker.debian.org/tracker/CVE-2026-119188 
                         forge | CVE-2026-125336  | https://security-tracker.debian.org/tracker/CVE-2026-125336 
                         forge | CVE-2026-125332  | https://security-tracker.debian.org/tracker/CVE-2026-125332 
                         forge | CVE-2026-125334  | https://security-tracker.debian.org/tracker/CVE-2026-125334 
                         forge | CVE-2026-125335  | https://security-tracker.debian.org/tracker/CVE-2026-125335 
                         forge | CVE-2026-125333  | https://security-tracker.debian.org/tracker/CVE-2026-125333 
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                    freeswitch | CVE-2026-116569  | https://security-tracker.debian.org/tracker/CVE-2026-116569 
                    freeswitch | CVE-2026-116572  | https://security-tracker.debian.org/tracker/CVE-2026-116572 
                    freeswitch | CVE-2026-116567  | https://security-tracker.debian.org/tracker/CVE-2026-116567 
                    freeswitch | CVE-2026-116571  | https://security-tracker.debian.org/tracker/CVE-2026-116571 
                    freeswitch | CVE-2026-116568  | https://security-tracker.debian.org/tracker/CVE-2026-116568 
                    freeswitch | CVE-2026-116570  | https://security-tracker.debian.org/tracker/CVE-2026-116570 
                    freeswitch | CVE-2026-49847   | https://security-tracker.debian.org/tracker/CVE-2026-49847  
                    freeswitch | CVE-2026-49843   | https://security-tracker.debian.org/tracker/CVE-2026-49843  
                    freeswitch | CVE-2026-49840   | https://security-tracker.debian.org/tracker/CVE-2026-49840  
                    freeswitch | CVE-2026-49841   | https://security-tracker.debian.org/tracker/CVE-2026-49841  
                    freeswitch | CVE-2026-49842   | https://security-tracker.debian.org/tracker/CVE-2026-49842  
                    freeswitch | CVE-2026-49848   | https://security-tracker.debian.org/tracker/CVE-2026-49848  
                    freeswitch | CVE-2026-116789  | https://security-tracker.debian.org/tracker/CVE-2026-116789 
                    freeswitch | CVE-2026-116790  | https://security-tracker.debian.org/tracker/CVE-2026-116790 
                    freeswitch | CVE-2026-116781  | https://security-tracker.debian.org/tracker/CVE-2026-116781 
                    freeswitch | CVE-2026-116786  | https://security-tracker.debian.org/tracker/CVE-2026-116786 
                    freeswitch | CVE-2026-116784  | https://security-tracker.debian.org/tracker/CVE-2026-116784 
                    freeswitch | CVE-2026-116788  | https://security-tracker.debian.org/tracker/CVE-2026-116788 
                    freeswitch | CVE-2026-116783  | https://security-tracker.debian.org/tracker/CVE-2026-116783 
                    freeswitch | CVE-2026-116785  | https://security-tracker.debian.org/tracker/CVE-2026-116785 
                    freeswitch | CVE-2026-116780  | https://security-tracker.debian.org/tracker/CVE-2026-116780 
                    freeswitch | CVE-2026-116779  | https://security-tracker.debian.org/tracker/CVE-2026-116779 
                    freeswitch | CVE-2026-116782  | https://security-tracker.debian.org/tracker/CVE-2026-116782 
                    freeswitch | CVE-2026-116787  | https://security-tracker.debian.org/tracker/CVE-2026-116787 
                    freeswitch | CVE-2026-115928  | https://security-tracker.debian.org/tracker/CVE-2026-115928 
                    freeswitch | CVE-2026-49472   | https://security-tracker.debian.org/tracker/CVE-2026-49472  
                    freeswitch | CVE-2026-49475   | https://security-tracker.debian.org/tracker/CVE-2026-49475  
                    freeswitch | CVE-2026-45771   | https://security-tracker.debian.org/tracker/CVE-2026-45771  
                           frr | CVE-2025-61101   | https://security-tracker.debian.org/tracker/CVE-2025-61101  
                           frr | CVE-2025-61107   | https://security-tracker.debian.org/tracker/CVE-2025-61107  
                           frr | CVE-2025-61105   | https://security-tracker.debian.org/tracker/CVE-2025-61105  
                           frr | CVE-2025-61106   | https://security-tracker.debian.org/tracker/CVE-2025-61106  
                           frr | CVE-2025-61103   | https://security-tracker.debian.org/tracker/CVE-2025-61103  
                           frr | CVE-2025-61104   | https://security-tracker.debian.org/tracker/CVE-2025-61104  
                           frr | CVE-2025-61100   | https://security-tracker.debian.org/tracker/CVE-2025-61100  
                           frr | CVE-2025-61102   | https://security-tracker.debian.org/tracker/CVE-2025-61102  
                           frr | CVE-2025-61099   | https://security-tracker.debian.org/tracker/CVE-2025-61099  
                           frr | CVE-2026-28532   | https://security-tracker.debian.org/tracker/CVE-2026-28532  
                           frr | CVE-2026-37458   | https://security-tracker.debian.org/tracker/CVE-2026-37458  
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                        giflib | CVE-2024-45993   | https://security-tracker.debian.org/tracker/CVE-2024-45993  
                        giflib | CVE-2026-26740   | https://security-tracker.debian.org/tracker/CVE-2026-26740  
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                          grpc | CVE-2026-33186   | https://security-tracker.debian.org/tracker/CVE-2026-33186  
                         grub2 | CVE-2024-2312    | https://security-tracker.debian.org/tracker/CVE-2024-2312   
                         grub2 | CVE-2025-61662   | https://security-tracker.debian.org/tracker/CVE-2025-61662  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                          gzip | CVE-2026-41991   | https://security-tracker.debian.org/tracker/CVE-2026-41991  
                          gzip | CVE-2026-41992   | https://security-tracker.debian.org/tracker/CVE-2026-41992  
                       haproxy | CVE-2026-33555   | https://security-tracker.debian.org/tracker/CVE-2026-33555  
                      harfbuzz | CVE-2026-22693   | https://security-tracker.debian.org/tracker/CVE-2026-22693  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         janet | CVE-2026-2240    | https://security-tracker.debian.org/tracker/CVE-2026-2240   
                         janet | CVE-2026-2242    | https://security-tracker.debian.org/tracker/CVE-2026-2242   
                         janet | CVE-2026-2241    | https://security-tracker.debian.org/tracker/CVE-2026-2241   
                         janet | CVE-2026-2869    | https://security-tracker.debian.org/tracker/CVE-2026-2869   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                            jq | CVE-2026-43895   | https://security-tracker.debian.org/tracker/CVE-2026-43895  
                            jq | CVE-2026-47770   | https://security-tracker.debian.org/tracker/CVE-2026-47770  
                         libao | CVE-2017-11548   | https://security-tracker.debian.org/tracker/CVE-2017-11548  
                       libbson | CVE-2024-6381    | https://security-tracker.debian.org/tracker/CVE-2024-6381   
                       libbson | CVE-2025-0755    | https://security-tracker.debian.org/tracker/CVE-2025-0755   
                       libcdio | CVE-2024-36600   | https://security-tracker.debian.org/tracker/CVE-2024-36600  
                       libcoap | CVE-2026-29013   | https://security-tracker.debian.org/tracker/CVE-2026-29013  
                  libfreeimage | CVE-2019-12212   | https://security-tracker.debian.org/tracker/CVE-2019-12212  
                  libfreeimage | CVE-2019-12214   | https://security-tracker.debian.org/tracker/CVE-2019-12214  
                  libfreeimage | CVE-2020-21428   | https://security-tracker.debian.org/tracker/CVE-2020-21428  
                  libfreeimage | CVE-2020-21427   | https://security-tracker.debian.org/tracker/CVE-2020-21427  
                  libfreeimage | CVE-2020-21426   | https://security-tracker.debian.org/tracker/CVE-2020-21426  
                  libfreeimage | CVE-2023-47993   | https://security-tracker.debian.org/tracker/CVE-2023-47993  
                  libfreeimage | CVE-2023-47996   | https://security-tracker.debian.org/tracker/CVE-2023-47996  
                  libfreeimage | CVE-2023-47992   | https://security-tracker.debian.org/tracker/CVE-2023-47992  
                  libfreeimage | CVE-2023-47994   | https://security-tracker.debian.org/tracker/CVE-2023-47994  
                  libfreeimage | CVE-2024-31570   | https://security-tracker.debian.org/tracker/CVE-2024-31570  
                  libfreeimage | CVE-2025-70968   | https://security-tracker.debian.org/tracker/CVE-2025-70968  
                  libfreeimage | CVE-2025-65803   | https://security-tracker.debian.org/tracker/CVE-2025-65803  
                      libglib2 | CVE-2025-14512   | https://security-tracker.debian.org/tracker/CVE-2025-14512  
                      libglib2 | CVE-2025-13601   | https://security-tracker.debian.org/tracker/CVE-2025-13601  
                      libglib2 | CVE-2025-4056    | https://security-tracker.debian.org/tracker/CVE-2025-4056   
                      libglib2 | CVE-2026-58012   | https://security-tracker.debian.org/tracker/CVE-2026-58012  
                      libglib2 | CVE-2026-58011   | https://security-tracker.debian.org/tracker/CVE-2026-58011  
                      libglib2 | CVE-2026-58010   | https://security-tracker.debian.org/tracker/CVE-2026-58010  
                      libglib2 | CVE-2026-58015   | https://security-tracker.debian.org/tracker/CVE-2026-58015  
                      libglib2 | CVE-2026-58013   | https://security-tracker.debian.org/tracker/CVE-2026-58013  
                      libglib2 | CVE-2026-58014   | https://security-tracker.debian.org/tracker/CVE-2026-58014  
            libglib2-bootstrap | CVE-2025-14512   | https://security-tracker.debian.org/tracker/CVE-2025-14512  
            libglib2-bootstrap | CVE-2025-13601   | https://security-tracker.debian.org/tracker/CVE-2025-13601  
            libglib2-bootstrap | CVE-2025-14087   | https://security-tracker.debian.org/tracker/CVE-2025-14087  
            libglib2-bootstrap | CVE-2025-6052    | https://security-tracker.debian.org/tracker/CVE-2025-6052   
            libglib2-bootstrap | CVE-2025-4056    | https://security-tracker.debian.org/tracker/CVE-2025-4056   
            libglib2-bootstrap | CVE-2026-58012   | https://security-tracker.debian.org/tracker/CVE-2026-58012  
            libglib2-bootstrap | CVE-2026-58011   | https://security-tracker.debian.org/tracker/CVE-2026-58011  
            libglib2-bootstrap | CVE-2026-58010   | https://security-tracker.debian.org/tracker/CVE-2026-58010  
            libglib2-bootstrap | CVE-2026-58015   | https://security-tracker.debian.org/tracker/CVE-2026-58015  
            libglib2-bootstrap | CVE-2026-58016   | https://security-tracker.debian.org/tracker/CVE-2026-58016  
            libglib2-bootstrap | CVE-2026-58013   | https://security-tracker.debian.org/tracker/CVE-2026-58013  
            libglib2-bootstrap | CVE-2026-58014   | https://security-tracker.debian.org/tracker/CVE-2026-58014  
                       libgtk2 | CVE-2014-1949    | https://security-tracker.debian.org/tracker/CVE-2014-1949   
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                        libssh | CVE-2025-14821   | https://security-tracker.debian.org/tracker/CVE-2025-14821  
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2009-1760    | https://security-tracker.debian.org/tracker/CVE-2009-1760   
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                mesa3d-headers | CVE-2026-40393   | https://security-tracker.debian.org/tracker/CVE-2026-40393  
                   micropython | CVE-2024-8947    | https://security-tracker.debian.org/tracker/CVE-2024-8947   
                   micropython | CVE-2026-1998    | https://security-tracker.debian.org/tracker/CVE-2026-1998   
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                       nghttp2 | CVE-2026-58055   | https://security-tracker.debian.org/tracker/CVE-2026-58055  
                          nmap | CVE-2026-58058   | https://security-tracker.debian.org/tracker/CVE-2026-58058  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                       opencv3 | CVE-2019-15939   | https://security-tracker.debian.org/tracker/CVE-2019-15939  
                       opencv3 | CVE-2019-19624   | https://security-tracker.debian.org/tracker/CVE-2019-19624  
                       opencv3 | CVE-2019-14493   | https://security-tracker.debian.org/tracker/CVE-2019-14493  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                       openssh | CVE-2026-106587  | https://security-tracker.debian.org/tracker/CVE-2026-106587 
                       openssh | CVE-2026-106582  | https://security-tracker.debian.org/tracker/CVE-2026-106582 
                       openssh | CVE-2026-106584  | https://security-tracker.debian.org/tracker/CVE-2026-106584 
                       openssh | CVE-2026-106553  | https://security-tracker.debian.org/tracker/CVE-2026-106553 
                       openssh | CVE-2026-106555  | https://security-tracker.debian.org/tracker/CVE-2026-106555 
                       openssh | CVE-2026-106585  | https://security-tracker.debian.org/tracker/CVE-2026-106585 
                       openssh | CVE-2026-106552  | https://security-tracker.debian.org/tracker/CVE-2026-106552 
                       openssh | CVE-2026-106586  | https://security-tracker.debian.org/tracker/CVE-2026-106586 
                      openswan | CVE-2019-10155   | https://security-tracker.debian.org/tracker/CVE-2019-10155  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                   openvmtools | CVE-2022-31693   | https://security-tracker.debian.org/tracker/CVE-2022-31693  
                   openvmtools | CVE-2022-22943   | https://security-tracker.debian.org/tracker/CVE-2022-22943  
                   openvmtools | CVE-2023-20867   | https://security-tracker.debian.org/tracker/CVE-2023-20867  
                   openvmtools | CVE-2023-20900   | https://security-tracker.debian.org/tracker/CVE-2023-20900  
                   openvmtools | CVE-2023-34057   | https://security-tracker.debian.org/tracker/CVE-2023-34057  
                   openvmtools | CVE-2023-34058   | https://security-tracker.debian.org/tracker/CVE-2023-34058  
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                       proftpd | CVE-2026-53994   | https://security-tracker.debian.org/tracker/CVE-2026-53994  
                       proftpd | CVE-2026-35025   | https://security-tracker.debian.org/tracker/CVE-2026-35025  
                       proftpd | CVE-2026-63091   | https://security-tracker.debian.org/tracker/CVE-2026-63091  
                       proftpd | CVE-2026-63090   | https://security-tracker.debian.org/tracker/CVE-2026-63090  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                      protobuf | CVE-2026-0994    | https://security-tracker.debian.org/tracker/CVE-2026-0994   
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                python-aiohttp | CVE-2025-69228   | https://security-tracker.debian.org/tracker/CVE-2025-69228  
                python-aiohttp | CVE-2025-69230   | https://security-tracker.debian.org/tracker/CVE-2025-69230  
                python-aiohttp | CVE-2025-69227   | https://security-tracker.debian.org/tracker/CVE-2025-69227  
                python-aiohttp | CVE-2025-69229   | https://security-tracker.debian.org/tracker/CVE-2025-69229  
                python-aiohttp | CVE-2025-69226   | https://security-tracker.debian.org/tracker/CVE-2025-69226  
                python-aiohttp | CVE-2025-69223   | https://security-tracker.debian.org/tracker/CVE-2025-69223  
                python-aiohttp | CVE-2025-69224   | https://security-tracker.debian.org/tracker/CVE-2025-69224  
                python-aiohttp | CVE-2025-69225   | https://security-tracker.debian.org/tracker/CVE-2025-69225  
                python-aiohttp | CVE-2026-47265   | https://security-tracker.debian.org/tracker/CVE-2026-47265  
                python-aiohttp | CVE-2026-69243   | https://security-tracker.debian.org/tracker/CVE-2026-69243  
                python-aiohttp | CVE-2026-69244   | https://security-tracker.debian.org/tracker/CVE-2026-69244  
                python-aiohttp | CVE-2026-111063  | https://security-tracker.debian.org/tracker/CVE-2026-111063 
                python-aiohttp | CVE-2026-111065  | https://security-tracker.debian.org/tracker/CVE-2026-111065 
                python-aiohttp | CVE-2026-111064  | https://security-tracker.debian.org/tracker/CVE-2026-111064 
                python-aiohttp | CVE-2026-111066  | https://security-tracker.debian.org/tracker/CVE-2026-111066 
                python-aiohttp | CVE-2026-22815   | https://security-tracker.debian.org/tracker/CVE-2026-22815  
                python-aiohttp | CVE-2026-54280   | https://security-tracker.debian.org/tracker/CVE-2026-54280  
                python-aiohttp | CVE-2026-54274   | https://security-tracker.debian.org/tracker/CVE-2026-54274  
                python-aiohttp | CVE-2026-54273   | https://security-tracker.debian.org/tracker/CVE-2026-54273  
                python-aiohttp | CVE-2026-54279   | https://security-tracker.debian.org/tracker/CVE-2026-54279  
                python-aiohttp | CVE-2026-54277   | https://security-tracker.debian.org/tracker/CVE-2026-54277  
                python-aiohttp | CVE-2026-54275   | https://security-tracker.debian.org/tracker/CVE-2026-54275  
                python-aiohttp | CVE-2026-54276   | https://security-tracker.debian.org/tracker/CVE-2026-54276  
                python-aiohttp | CVE-2026-54278   | https://security-tracker.debian.org/tracker/CVE-2026-54278  
                python-aiohttp | CVE-2026-128126  | https://security-tracker.debian.org/tracker/CVE-2026-128126 
                python-aiohttp | CVE-2026-128132  | https://security-tracker.debian.org/tracker/CVE-2026-128132 
                python-aiohttp | CVE-2026-128127  | https://security-tracker.debian.org/tracker/CVE-2026-128127 
                python-aiohttp | CVE-2026-128129  | https://security-tracker.debian.org/tracker/CVE-2026-128129 
                python-aiohttp | CVE-2026-128124  | https://security-tracker.debian.org/tracker/CVE-2026-128124 
                python-aiohttp | CVE-2026-128125  | https://security-tracker.debian.org/tracker/CVE-2026-128125 
                python-aiohttp | CVE-2026-111749  | https://security-tracker.debian.org/tracker/CVE-2026-111749 
                python-aiohttp | CVE-2026-111750  | https://security-tracker.debian.org/tracker/CVE-2026-111750 
                python-aiohttp | CVE-2026-111748  | https://security-tracker.debian.org/tracker/CVE-2026-111748 
                python-aiohttp | CVE-2026-34516   | https://security-tracker.debian.org/tracker/CVE-2026-34516  
                python-aiohttp | CVE-2026-34514   | https://security-tracker.debian.org/tracker/CVE-2026-34514  
                python-aiohttp | CVE-2026-34519   | https://security-tracker.debian.org/tracker/CVE-2026-34519  
                python-aiohttp | CVE-2026-34520   | https://security-tracker.debian.org/tracker/CVE-2026-34520  
                python-aiohttp | CVE-2026-34513   | https://security-tracker.debian.org/tracker/CVE-2026-34513  
                python-aiohttp | CVE-2026-34517   | https://security-tracker.debian.org/tracker/CVE-2026-34517  
                python-aiohttp | CVE-2026-34525   | https://security-tracker.debian.org/tracker/CVE-2026-34525  
                python-aiohttp | CVE-2026-34518   | https://security-tracker.debian.org/tracker/CVE-2026-34518  
                python-aiohttp | CVE-2026-34515   | https://security-tracker.debian.org/tracker/CVE-2026-34515  
                python-aiohttp | CVE-2026-123817  | https://security-tracker.debian.org/tracker/CVE-2026-123817 
                python-aiohttp | CVE-2026-34993   | https://security-tracker.debian.org/tracker/CVE-2026-34993  
                python-aiohttp | CVE-2026-50269   | https://security-tracker.debian.org/tracker/CVE-2026-50269  
               python-asyncssh | CVE-2026-45309   | https://security-tracker.debian.org/tracker/CVE-2026-45309  
           python-cryptography | CVE-2026-26007   | https://security-tracker.debian.org/tracker/CVE-2026-26007  
                 python-dotenv | CVE-2026-28684   | https://security-tracker.debian.org/tracker/CVE-2026-28684  
                  python-ecdsa | CVE-2026-33936   | https://security-tracker.debian.org/tracker/CVE-2026-33936  
               python-httplib2 | CVE-2026-59939   | https://security-tracker.debian.org/tracker/CVE-2026-59939  
                   python-lxml | CVE-2026-41066   | https://security-tracker.debian.org/tracker/CVE-2026-41066  
                   python-mako | CVE-2026-41205   | https://security-tracker.debian.org/tracker/CVE-2026-41205  
              python-multipart | CVE-2026-53538   | https://security-tracker.debian.org/tracker/CVE-2026-53538  
              python-multipart | CVE-2026-53540   | https://security-tracker.debian.org/tracker/CVE-2026-53540  
              python-multipart | CVE-2026-53539   | https://security-tracker.debian.org/tracker/CVE-2026-53539  
              python-multipart | CVE-2026-53537   | https://security-tracker.debian.org/tracker/CVE-2026-53537  
              python-multipart | CVE-2026-40347   | https://security-tracker.debian.org/tracker/CVE-2026-40347  
                 python-pillow | CVE-2026-96778   | https://security-tracker.debian.org/tracker/CVE-2026-96778  
                 python-pillow | CVE-2026-54059   | https://security-tracker.debian.org/tracker/CVE-2026-54059  
                 python-pillow | CVE-2026-54058   | https://security-tracker.debian.org/tracker/CVE-2026-54058  
                 python-pillow | CVE-2026-54060   | https://security-tracker.debian.org/tracker/CVE-2026-54060  
                 python-pillow | CVE-2026-96640   | https://security-tracker.debian.org/tracker/CVE-2026-96640  
                 python-pillow | CVE-2026-96642   | https://security-tracker.debian.org/tracker/CVE-2026-96642  
                 python-pillow | CVE-2026-96637   | https://security-tracker.debian.org/tracker/CVE-2026-96637  
                 python-pillow | CVE-2026-96643   | https://security-tracker.debian.org/tracker/CVE-2026-96643  
                 python-pillow | CVE-2026-96644   | https://security-tracker.debian.org/tracker/CVE-2026-96644  
                 python-pillow | CVE-2026-96638   | https://security-tracker.debian.org/tracker/CVE-2026-96638  
                 python-pillow | CVE-2026-96641   | https://security-tracker.debian.org/tracker/CVE-2026-96641  
                 python-pillow | CVE-2026-96639   | https://security-tracker.debian.org/tracker/CVE-2026-96639  
                 python-pillow | CVE-2026-96636   | https://security-tracker.debian.org/tracker/CVE-2026-96636  
                 python-pillow | CVE-2026-112895  | https://security-tracker.debian.org/tracker/CVE-2026-112895 
                 python-pillow | CVE-2026-112898  | https://security-tracker.debian.org/tracker/CVE-2026-112898 
                 python-pillow | CVE-2026-112899  | https://security-tracker.debian.org/tracker/CVE-2026-112899 
                 python-pillow | CVE-2026-112896  | https://security-tracker.debian.org/tracker/CVE-2026-112896 
                 python-pillow | CVE-2026-112897  | https://security-tracker.debian.org/tracker/CVE-2026-112897 
                 python-pillow | CVE-2026-112894  | https://security-tracker.debian.org/tracker/CVE-2026-112894 
                 python-pillow | CVE-2026-112891  | https://security-tracker.debian.org/tracker/CVE-2026-112891 
                 python-pillow | CVE-2026-112893  | https://security-tracker.debian.org/tracker/CVE-2026-112893 
                 python-pillow | CVE-2026-112892  | https://security-tracker.debian.org/tracker/CVE-2026-112892 
                 python-pillow | CVE-2026-112400  | https://security-tracker.debian.org/tracker/CVE-2026-112400 
                 python-pillow | CVE-2026-112403  | https://security-tracker.debian.org/tracker/CVE-2026-112403 
                 python-pillow | CVE-2026-112401  | https://security-tracker.debian.org/tracker/CVE-2026-112401 
                 python-pillow | CVE-2026-112406  | https://security-tracker.debian.org/tracker/CVE-2026-112406 
                 python-pillow | CVE-2026-112404  | https://security-tracker.debian.org/tracker/CVE-2026-112404 
                 python-pillow | CVE-2026-112402  | https://security-tracker.debian.org/tracker/CVE-2026-112402 
                 python-pillow | CVE-2026-55379   | https://security-tracker.debian.org/tracker/CVE-2026-55379  
                 python-pillow | CVE-2026-55380   | https://security-tracker.debian.org/tracker/CVE-2026-55380  
                 python-pillow | CVE-2026-112390  | https://security-tracker.debian.org/tracker/CVE-2026-112390 
                 python-pillow | CVE-2026-112397  | https://security-tracker.debian.org/tracker/CVE-2026-112397 
                 python-pillow | CVE-2026-112392  | https://security-tracker.debian.org/tracker/CVE-2026-112392 
                 python-pillow | CVE-2026-112393  | https://security-tracker.debian.org/tracker/CVE-2026-112393 
                 python-pillow | CVE-2026-112399  | https://security-tracker.debian.org/tracker/CVE-2026-112399 
                 python-pillow | CVE-2026-112394  | https://security-tracker.debian.org/tracker/CVE-2026-112394 
                 python-pillow | CVE-2026-112391  | https://security-tracker.debian.org/tracker/CVE-2026-112391 
                 python-pillow | CVE-2026-112395  | https://security-tracker.debian.org/tracker/CVE-2026-112395 
                 python-pillow | CVE-2026-112398  | https://security-tracker.debian.org/tracker/CVE-2026-112398 
                 python-pillow | CVE-2026-59199   | https://security-tracker.debian.org/tracker/CVE-2026-59199  
                 python-pillow | CVE-2026-59198   | https://security-tracker.debian.org/tracker/CVE-2026-59198  
                 python-pillow | CVE-2026-59197   | https://security-tracker.debian.org/tracker/CVE-2026-59197  
                 python-pillow | CVE-2026-40192   | https://security-tracker.debian.org/tracker/CVE-2026-40192  
                 python-pillow | CVE-2026-112902  | https://security-tracker.debian.org/tracker/CVE-2026-112902 
                 python-pillow | CVE-2026-112901  | https://security-tracker.debian.org/tracker/CVE-2026-112901 
                 python-pillow | CVE-2026-112900  | https://security-tracker.debian.org/tracker/CVE-2026-112900 
                 python-pillow | CVE-2026-55798   | https://security-tracker.debian.org/tracker/CVE-2026-55798  
                 python-pillow | CVE-2026-42311   | https://security-tracker.debian.org/tracker/CVE-2026-42311  
                 python-pillow | CVE-2026-42310   | https://security-tracker.debian.org/tracker/CVE-2026-42310  
                 python-pillow | CVE-2026-42308   | https://security-tracker.debian.org/tracker/CVE-2026-42308  
                 python-pillow | CVE-2026-25990   | https://security-tracker.debian.org/tracker/CVE-2026-25990  
                 python-pillow | CVE-2026-59200   | https://security-tracker.debian.org/tracker/CVE-2026-59200  
                 python-pillow | CVE-2026-59205   | https://security-tracker.debian.org/tracker/CVE-2026-59205  
                 python-pillow | CVE-2026-59204   | https://security-tracker.debian.org/tracker/CVE-2026-59204  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                  python-pyjwt | CVE-2026-102275  | https://security-tracker.debian.org/tracker/CVE-2026-102275 
                  python-pyjwt | CVE-2026-102271  | https://security-tracker.debian.org/tracker/CVE-2026-102271 
                  python-pyjwt | CVE-2026-102274  | https://security-tracker.debian.org/tracker/CVE-2026-102274 
                  python-pyjwt | CVE-2026-102269  | https://security-tracker.debian.org/tracker/CVE-2026-102269 
                  python-pyjwt | CVE-2026-102268  | https://security-tracker.debian.org/tracker/CVE-2026-102268 
                  python-pyjwt | CVE-2026-102267  | https://security-tracker.debian.org/tracker/CVE-2026-102267 
                  python-pyjwt | CVE-2026-102270  | https://security-tracker.debian.org/tracker/CVE-2026-102270 
                  python-pyjwt | CVE-2026-48522   | https://security-tracker.debian.org/tracker/CVE-2026-48522  
                  python-pyjwt | CVE-2026-48524   | https://security-tracker.debian.org/tracker/CVE-2026-48524  
                  python-pyjwt | CVE-2026-48526   | https://security-tracker.debian.org/tracker/CVE-2026-48526  
                  python-pyjwt | CVE-2026-48525   | https://security-tracker.debian.org/tracker/CVE-2026-48525  
                  python-pyjwt | CVE-2026-48523   | https://security-tracker.debian.org/tracker/CVE-2026-48523  
                  python-pyjwt | CVE-2026-103001  | https://security-tracker.debian.org/tracker/CVE-2026-103001 
                  python-pyjwt | CVE-2026-101917  | https://security-tracker.debian.org/tracker/CVE-2026-101917 
                  python-pyjwt | CVE-2026-101918  | https://security-tracker.debian.org/tracker/CVE-2026-101918 
              python-starlette | CVE-2026-48818   | https://security-tracker.debian.org/tracker/CVE-2026-48818  
              python-starlette | CVE-2026-48817   | https://security-tracker.debian.org/tracker/CVE-2026-48817  
              python-starlette | CVE-2026-54282   | https://security-tracker.debian.org/tracker/CVE-2026-54282  
              python-starlette | CVE-2026-54283   | https://security-tracker.debian.org/tracker/CVE-2026-54283  
              python-starlette | CVE-2026-48710   | https://security-tracker.debian.org/tracker/CVE-2026-48710  
                python-tornado | CVE-2026-35536   | https://security-tracker.debian.org/tracker/CVE-2026-35536  
                python-tornado | CVE-2026-31958   | https://security-tracker.debian.org/tracker/CVE-2026-31958  
                python-urllib3 | CVE-2026-97688   | https://security-tracker.debian.org/tracker/CVE-2026-97688  
                python-urllib3 | CVE-2026-97689   | https://security-tracker.debian.org/tracker/CVE-2026-97689  
                python-urllib3 | CVE-2026-97687   | https://security-tracker.debian.org/tracker/CVE-2026-97687  
               python-werkzeug | CVE-2025-66221   | https://security-tracker.debian.org/tracker/CVE-2025-66221  
               python-werkzeug | CVE-2026-21860   | https://security-tracker.debian.org/tracker/CVE-2026-21860  
               python-werkzeug | CVE-2026-27199   | https://security-tracker.debian.org/tracker/CVE-2026-27199  
                       python3 | CVE-2025-13837   | https://security-tracker.debian.org/tracker/CVE-2025-13837  
                       python3 | CVE-2025-12781   | https://security-tracker.debian.org/tracker/CVE-2025-12781  
                       python3 | CVE-2025-13462   | https://security-tracker.debian.org/tracker/CVE-2025-13462  
                       python3 | CVE-2025-12084   | https://security-tracker.debian.org/tracker/CVE-2025-12084  
                       python3 | CVE-2026-7210    | https://security-tracker.debian.org/tracker/CVE-2026-7210   
                       python3 | CVE-2026-6019    | https://security-tracker.debian.org/tracker/CVE-2026-6019   
                       python3 | CVE-2026-3644    | https://security-tracker.debian.org/tracker/CVE-2026-3644   
                       python3 | CVE-2026-4519    | https://security-tracker.debian.org/tracker/CVE-2026-4519   
                       python3 | CVE-2026-3087    | https://security-tracker.debian.org/tracker/CVE-2026-3087   
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                          qemu | CVE-2025-54566   | https://security-tracker.debian.org/tracker/CVE-2025-54566  
                          qemu | CVE-2025-54567   | https://security-tracker.debian.org/tracker/CVE-2025-54567  
                qt6declarative | CVE-2025-14576   | https://security-tracker.debian.org/tracker/CVE-2025-14576  
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                          runc | CVE-2026-41579   | https://security-tracker.debian.org/tracker/CVE-2026-41579  
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                        sqlite | CVE-2026-119379  | https://security-tracker.debian.org/tracker/CVE-2026-119379 
                        sqlite | CVE-2026-119377  | https://security-tracker.debian.org/tracker/CVE-2026-119377 
                        sqlite | CVE-2026-119376  | https://security-tracker.debian.org/tracker/CVE-2026-119376 
                        sqlite | CVE-2026-119371  | https://security-tracker.debian.org/tracker/CVE-2026-119371 
                        sqlite | CVE-2026-119373  | https://security-tracker.debian.org/tracker/CVE-2026-119373 
                        sqlite | CVE-2026-119375  | https://security-tracker.debian.org/tracker/CVE-2026-119375 
                        sqlite | CVE-2026-119378  | https://security-tracker.debian.org/tracker/CVE-2026-119378 
                        sqlite | CVE-2026-119374  | https://security-tracker.debian.org/tracker/CVE-2026-119374 
                        sqlite | CVE-2026-119372  | https://security-tracker.debian.org/tracker/CVE-2026-119372 
                        sqlite | CVE-2026-119591  | https://security-tracker.debian.org/tracker/CVE-2026-119591 
                         squid | CVE-2026-32748   | https://security-tracker.debian.org/tracker/CVE-2026-32748  
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                       systemd | CVE-2026-40226   | https://security-tracker.debian.org/tracker/CVE-2026-40226  
                       systemd | CVE-2026-40225   | https://security-tracker.debian.org/tracker/CVE-2026-40225  
                       systemd | CVE-2026-29111   | https://security-tracker.debian.org/tracker/CVE-2026-29111  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                   uboot-tools | CVE-2022-2347    | https://security-tracker.debian.org/tracker/CVE-2022-2347   
                   uboot-tools | CVE-2022-30767   | https://security-tracker.debian.org/tracker/CVE-2022-30767  
                   uboot-tools | CVE-2022-33103   | https://security-tracker.debian.org/tracker/CVE-2022-33103  
                   uboot-tools | CVE-2022-34835   | https://security-tracker.debian.org/tracker/CVE-2022-34835  
                   uboot-tools | CVE-2024-42040   | https://security-tracker.debian.org/tracker/CVE-2024-42040  
                   uboot-tools | CVE-2024-57259   | https://security-tracker.debian.org/tracker/CVE-2024-57259  
                   uboot-tools | CVE-2024-57254   | https://security-tracker.debian.org/tracker/CVE-2024-57254  
                   uboot-tools | CVE-2024-57257   | https://security-tracker.debian.org/tracker/CVE-2024-57257  
                   uboot-tools | CVE-2024-57258   | https://security-tracker.debian.org/tracker/CVE-2024-57258  
                   uboot-tools | CVE-2024-57255   | https://security-tracker.debian.org/tracker/CVE-2024-57255  
                   uboot-tools | CVE-2024-57256   | https://security-tracker.debian.org/tracker/CVE-2024-57256  
                   uboot-tools | CVE-2026-29009   | https://security-tracker.debian.org/tracker/CVE-2026-29009  
                   uboot-tools | CVE-2026-29008   | https://security-tracker.debian.org/tracker/CVE-2026-29008  
                   uboot-tools | CVE-2026-29007   | https://security-tracker.debian.org/tracker/CVE-2026-29007  
                   uboot-tools | CVE-2026-46728   | https://security-tracker.debian.org/tracker/CVE-2026-46728  
                       unbound | CVE-2026-131913  | https://security-tracker.debian.org/tracker/CVE-2026-131913 
                       unbound | CVE-2026-109125  | https://security-tracker.debian.org/tracker/CVE-2026-109125 
                       unbound | CVE-2026-35501   | https://security-tracker.debian.org/tracker/CVE-2026-35501  
                       unbound | CVE-2026-134909  | https://security-tracker.debian.org/tracker/CVE-2026-134909 
                       unbound | CVE-2026-134912  | https://security-tracker.debian.org/tracker/CVE-2026-134912 
                       unbound | CVE-2026-134918  | https://security-tracker.debian.org/tracker/CVE-2026-134918 
                       unbound | CVE-2026-97206   | https://security-tracker.debian.org/tracker/CVE-2026-97206  
                       unbound | CVE-2026-133572  | https://security-tracker.debian.org/tracker/CVE-2026-133572 
                       unbound | CVE-2026-133569  | https://security-tracker.debian.org/tracker/CVE-2026-133569 
                       unbound | CVE-2026-133557  | https://security-tracker.debian.org/tracker/CVE-2026-133557 
                       unbound | CVE-2026-96405   | https://security-tracker.debian.org/tracker/CVE-2026-96405  
                       unbound | CVE-2026-50106   | https://security-tracker.debian.org/tracker/CVE-2026-50106  
                       unbound | CVE-2026-129515  | https://security-tracker.debian.org/tracker/CVE-2026-129515 
                       unbound | CVE-2026-137154  | https://security-tracker.debian.org/tracker/CVE-2026-137154 
                         unrar | CVE-2022-30333   | https://security-tracker.debian.org/tracker/CVE-2022-30333  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-27456   | https://security-tracker.debian.org/tracker/CVE-2026-27456  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28697   | https://security-tracker.debian.org/tracker/CVE-2021-28697  
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28693   | https://security-tracker.debian.org/tracker/CVE-2021-28693  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28690   | https://security-tracker.debian.org/tracker/CVE-2021-28690  
                           xen | CVE-2021-28687   | https://security-tracker.debian.org/tracker/CVE-2021-28687  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28707   | https://security-tracker.debian.org/tracker/CVE-2021-28707  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28708   | https://security-tracker.debian.org/tracker/CVE-2021-28708  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28704   | https://security-tracker.debian.org/tracker/CVE-2021-28704  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-28702   | https://security-tracker.debian.org/tracker/CVE-2021-28702  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26357   | https://security-tracker.debian.org/tracker/CVE-2022-26357  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42331   | https://security-tracker.debian.org/tracker/CVE-2022-42331  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-42333   | https://security-tracker.debian.org/tracker/CVE-2022-42333  
                           xen | CVE-2022-42334   | https://security-tracker.debian.org/tracker/CVE-2022-42334  
                           xen | CVE-2022-33746   | https://security-tracker.debian.org/tracker/CVE-2022-33746  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-46837   | https://security-tracker.debian.org/tracker/CVE-2023-46837  
                           xen | CVE-2023-34322   | https://security-tracker.debian.org/tracker/CVE-2023-34322  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34323   | https://security-tracker.debian.org/tracker/CVE-2023-34323  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2023-34321   | https://security-tracker.debian.org/tracker/CVE-2023-34321  
                           xen | CVE-2024-31142   | https://security-tracker.debian.org/tracker/CVE-2024-31142  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2024-45818   | https://security-tracker.debian.org/tracker/CVE-2024-45818  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-27466   | https://security-tracker.debian.org/tracker/CVE-2025-27466  
                           xen | CVE-2025-58143   | https://security-tracker.debian.org/tracker/CVE-2025-58143  
                           xen | CVE-2025-58145   | https://security-tracker.debian.org/tracker/CVE-2025-58145  
                           xen | CVE-2025-58142   | https://security-tracker.debian.org/tracker/CVE-2025-58142  
                           xen | CVE-2025-58144   | https://security-tracker.debian.org/tracker/CVE-2025-58144  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  
                          zeek | CVE-2026-60109   | https://security-tracker.debian.org/tracker/CVE-2026-60109  
                          zeek | CVE-2026-60108   | https://security-tracker.debian.org/tracker/CVE-2026-60108  


-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
